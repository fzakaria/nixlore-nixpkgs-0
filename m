From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raddbg: init at 0.9.29-alpha-unstable-2026-11-04
Date: Thu, 08 Oct 2026 01:58:33 +0000
Message-ID: <571583.patch.f210c85b9eb2@nixpkgs.nixlore.dev>
In-Reply-To: <571583@nixpkgs.nixlore.dev>
References: <571583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571583/commits/f210c85b9eb2a5be467b6221974104bcbf608d44
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/EpicGames/raddebugger

Assisted-by: nix-init
---
 pkgs/by-name/ra/raddbg/package.nix | 70 ++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ra/raddbg/package.nix

diff --git a/pkgs/by-name/ra/raddbg/package.nix b/pkgs/by-name/ra/raddbg/package.nix
new file mode 100644
index 000000000000..6f0acd233352
--- /dev/null
+++ b/pkgs/by-name/ra/raddbg/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  makeWrapper,
+  freetype,
+  libx11,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libGL,
+  # At runtime
+  llvm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "raddbg";
+  version = "0.9.29-alpha-unstable-2026-11-04"; # Unstable until https://github.com/EpicGames/raddebugger/issues/985 is in a release
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "EpicGames";
+    repo = "raddebugger";
+    rev = "5b0d5f67a46af5fffa52322e95a116dabf393103";
+    hash = "sha256-fmFGAI2MCvvWAJ1GgmQ3rZOw5ocU+FzRpYSQeUH/z0o=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    freetype
+    libx11
+    libxext
+    libxfixes
+    libxrandr
+    libGL
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    bash ./build.sh raddbg gcc release
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 build/raddbg $out/bin/raddbg
+    wrapProgram $out/bin/raddbg \
+      --prefix PATH : ${lib.makeBinPath [ llvm ]}
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A native, user-mode, multi-process, graphical debugger";
+    homepage = "https://github.com/EpicGames/raddebugger";
+    changelog = "https://github.com/EpicGames/raddebugger/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iogamaster ];
+    mainProgram = "raddbg";
+    platforms = [ "x86_64-linux" ];
+  };
+})
