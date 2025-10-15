From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] fix commit
Date: Wed, 15 Oct 2025 13:18:50 +0000
Message-ID: <452256.patch.8a743dc45a26@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/8a743dc45a26a63114315d88bf95d244bb7b8a7c
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sglauncher/package.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/sg/sglauncher/package.nix

diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
new file mode 100644
index 000000000000..d660a58e0cbc
--- /dev/null
+++ b/pkgs/by-name/sg/sglauncher/package.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, }:
+
+stdenv.mkDerivation {
+  pname = "sglauncher";
+  version = "1.0";
+  src = fetchgit {
+    url = "https://codeberg.org/ItsZariep/SGLauncher";
+    hash = "sha256-NEAEqH4r7GG8f41ysbmGEyiWPYrc792rTlmMBp2csmw=";
+  };
+
+  nativeBuildInputs = [ pkgs.pkg-config ];
+  buildInputs = [ pkgs.gtk3 ];
+
+  buildPhase = ''
+    cd ./src
+    ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
+  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    cp sglauncher $out/bin
+  '';
+
+  meta = with pkgs.lib; {
+    description = "Simple GTK Launcher";
+    license = licenses.gpl3Only;
+  };
+}
