From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] fix commit
Date: Wed, 15 Oct 2025 13:18:52 +0000
Message-ID: <452256.patch.c5a7d0ef7e17@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/c5a7d0ef7e173db6cce553c434e73f1658670173
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sgde/default.nix            |  0
 pkgs/by-name/sg/sgde/sglauncher/package.nix | 27 ---------------------
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/by-name/sg/sgde/default.nix
 delete mode 100644 pkgs/by-name/sg/sgde/sglauncher/package.nix

diff --git a/pkgs/by-name/sg/sgde/default.nix b/pkgs/by-name/sg/sgde/default.nix
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/by-name/sg/sgde/sglauncher/package.nix b/pkgs/by-name/sg/sgde/sglauncher/package.nix
deleted file mode 100644
index 5065a322406a..000000000000
--- a/pkgs/by-name/sg/sgde/sglauncher/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, fetchgit, pkgs, }:
-
-stdenv.mkDerivation {
-  pname = "sglauncher";
-  version = "1.0";
-  src = fetchgit {
-    url = "https://codeberg.org/ItsZariep/SGLauncher";
-    hash = "sha256-NEAEqH4r7GG8f41ysbmGEyiWPYrc792rTlmMBp2csmw=";
-  };
-
-  nativeBuildInputs = [ pkgs.pkg-config ];
-  buildInputs = [ pkgs.gtk3 ];
-
-  buildPhase = ''
-    cd ./src
-    ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
-  '';
-  installPhase = ''
-    mkdir -p $out/bin
-    cp sglauncher $out/bin
-  '';
-
-  meta = with pkgs.lib; {
-    description = "Simple GTK Launcher";
-    license = licenses.gpl3Only;
-  };
-}
