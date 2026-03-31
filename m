From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcon: init at 1.3.0
Date: Tue, 31 Mar 2026 13:38:28 +0000
Message-ID: <505354.patch.a38e744798d6@nixpkgs.nixlore.dev>
In-Reply-To: <505354@nixpkgs.nixlore.dev>
References: <505354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505354/commits/a38e744798d6ecd5021628f061537cebff99cd72
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcon/package.nix | 62 ++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/bc/bcon/package.nix

diff --git a/pkgs/by-name/bc/bcon/package.nix b/pkgs/by-name/bc/bcon/package.nix
new file mode 100644
index 000000000000..2cacca4854f9
--- /dev/null
+++ b/pkgs/by-name/bc/bcon/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+  versionCheckHook,
+
+  pkg-config,
+  fontconfig,
+  systemd,
+  seatd,
+  libxkbcommon,
+  libgbm,
+  libinput,
+  libGL,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bcon";
+  version = "1.3.0";
+  src = fetchFromGitHub {
+    owner = "sanohiro";
+    repo = "bcon";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-R5eoqlrIAnZiixvBVJYF2Hg/LcNr/KSlFOqD9BDngh8=";
+  };
+
+  cargoHash = "sha256-4dADjDaGAfnBSdz9RtHHSrBlRR2qmA993OYpvYfpCI0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    versionCheckHook
+  ];
+
+  buildInputs = [
+    fontconfig
+    systemd
+    seatd
+    libxkbcommon
+    libgbm
+    libinput
+    libGL
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/bcon \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
+  '';
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "GPU-accelerated terminal emulator for Linux console (TTY)";
+    homepage = "https://github.com/sanohiro/bcon";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [ haruki7049 ];
+    mainProgram = "bcon";
+    changelog = "https://github.com/sanohiro/bcon/blob/v${finalAttrs.version}/CHANGELOG.md";
+    platforms = lib.platforms.linux;
+  };
+})
