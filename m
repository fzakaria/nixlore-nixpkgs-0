From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] packaged sglauncher
Date: Sun, 26 Oct 2025 22:55:43 +0000
Message-ID: <456028.patch.45bccd7ab5f9@nixpkgs.nixlore.dev>
In-Reply-To: <456028@nixpkgs.nixlore.dev>
References: <456028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456028/commits/45bccd7ab5f9c374d2a049965c72938e3125d5b8
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sglauncher/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sg/sglauncher/package.nix

diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
new file mode 100644
index 000000000000..afe8ecc6f34e
--- /dev/null
+++ b/pkgs/by-name/sg/sglauncher/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  fetchFromGitea,
+  lib,
+  pkgs,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sglauncher";
+  version = "1.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ItsZariep";
+    repo = "SGLauncher";
+    rev = finalAttrs.version;
+    hash = "sha256-zIhutvtNA0UJ8+nMWv2t6hMpO9wkYI2sjSNT78ggn58=";
+  };
+
+  nativeBuildInputs = [ pkgs.pkg-config ];
+  buildInputs = [ pkgs.gtk3 ];
+
+  buildPhase = ''
+    cd src
+    ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp sglauncher $out/bin
+  '';
+
+  meta = {
+    description = "Simple GTK Launcher";
+    homepage = "https://codeberg.org/ItsZariep/SGLauncher";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ reylak ];
+    mainProgram = "sglauncher";
+  };
+})
