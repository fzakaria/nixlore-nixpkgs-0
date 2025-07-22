From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n64recomp: init at 0-unstable-2025-09-06
Date: Tue, 22 Jul 2025 23:35:37 +0000
Message-ID: <427596.patch.d7211cd63280@nixpkgs.nixlore.dev>
In-Reply-To: <427596@nixpkgs.nixlore.dev>
References: <427596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427596/commits/d7211cd6328034696b025e9b938d22031394bc87
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n6/n64recomp/package.nix | 62 +++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/n6/n64recomp/package.nix

diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
new file mode 100644
index 000000000000..3b80aa278803
--- /dev/null
+++ b/pkgs/by-name/n6/n64recomp/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zip,
+  unzip,
+  makeWrapper,
+  installShellFiles,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "n64recomp";
+  version = "0-unstable-2025-09-06";
+
+  src = fetchFromGitHub {
+    owner = "N64Recomp";
+    repo = "N64Recomp";
+    rev = "6888c1f1df03349906acdec1a7ed3b308c86020c";
+    hash = "sha256-xIpbGtnGyK+UYBBk8/+33H/oFzZKstGCv8Q/OF04ukE=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    installShellFiles
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin {N64Recomp,RSPRecomp,RecompModTool}
+    install -Dm644 -t $out/share/licenses/n64recomp ../LICENSE
+
+    wrapProgram $out/bin/RecompModTool \
+      --prefix PATH : ${zip}/bin \
+      --prefix PATH : ${unzip}/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Tool to statically recompile N64 games into native executables";
+    homepage = "https://github.com/N64Recomp/N64Recomp";
+    license = with lib.licenses; [
+      # N64Recomp
+      mit
+
+      # reverse engineering
+      unfree
+    ];
+    maintainers = with lib.maintainers; [ qubitnano ];
+    mainProgram = "N64Recomp";
+    platforms = lib.platforms.linux;
+  };
+})
