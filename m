From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elektroid: 3.2.3 -> 3.3.2
Date: Fri, 10 Apr 2026 05:19:02 +0000
Message-ID: <508529.patch.e0f65a0c6cf5@nixpkgs.nixlore.dev>
In-Reply-To: <508529@nixpkgs.nixlore.dev>
References: <508529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508529/commits/e0f65a0c6cf5fc801a5e3628474b294b2e1b1f38
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elektroid/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/el/elektroid/package.nix b/pkgs/by-name/el/elektroid/package.nix
index a433315f4bc3..570a98ae3ce5 100644
--- a/pkgs/by-name/el/elektroid/package.nix
+++ b/pkgs/by-name/el/elektroid/package.nix
@@ -10,23 +10,20 @@
   libsndfile,
   libzip,
   pkg-config,
+  rubberband,
   stdenv,
   zlib,
 }:
 
-let
-  version = "3.2.3";
-in
-stdenv.mkDerivation {
-  inherit version;
-
+stdenv.mkDerivation (finalAttrs: {
   pname = "elektroid";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "dagargo";
     repo = "elektroid";
-    rev = version;
-    hash = "sha256-gK6WQA0KenyksLLFHejCXDTpBm2uhJwn6/E4TXUdeJ8=";
+    rev = finalAttrs.version;
+    hash = "sha256-ozpc2+sXOedmYYXdIH6HibGszLyKsT8QYS0Trhem6kI=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +39,7 @@ stdenv.mkDerivation {
     libsamplerate
     libsndfile
     libzip
+    rubberband
     zlib
   ];
 
@@ -51,4 +49,4 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ camelpunch ];
   };
-}
+})
