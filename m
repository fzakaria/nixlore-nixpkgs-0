From: "Thomas Zahner" <thomas.zahner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbera: 2.5.0 -> 3.0.0
Date: Sat, 15 Nov 2025 15:01:41 +0000
Message-ID: <461943.patch.50628ee22591@nixpkgs.nixlore.dev>
In-Reply-To: <461943@nixpkgs.nixlore.dev>
References: <461943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461943/commits/50628ee225918dec2b9b0078c0aade24b58fd6db
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerbera/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerbera/package.nix b/pkgs/by-name/ge/gerbera/package.nix
index 53b70d049588..b5e6ad4aa428 100644
--- a/pkgs/by-name/ge/gerbera/package.nix
+++ b/pkgs/by-name/ge/gerbera/package.nix
@@ -14,6 +14,8 @@
   sqlite,
   zlib,
   fmt,
+  jsoncpp,
+  icu77,
   # options
   enableMysql ? false,
   libmysqlclient,
@@ -121,13 +123,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "gerbera";
-  version = "2.5.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     repo = "gerbera";
     owner = "gerbera";
     rev = "v${version}";
-    sha256 = "sha256-3X8/8ewqXy9tvy4S9frmPENhsYTwaW6SydtJeiyVH1I=";
+    sha256 = "sha256-dszd4WSTjOWwLNha0yq1gtC5kxCrJMhnnhKYaor8JyU=";
   };
 
   postPatch =
@@ -140,6 +142,7 @@ stdenv.mkDerivation rec {
     in
     ''
       ${mysqlPatch}
+      substituteInPlace CMakeLists.txt --replace-fail /usr/share/bash-completion/completions $out/share/bash-completion/completions
     '';
 
   cmakeFlags = [
@@ -162,6 +165,8 @@ stdenv.mkDerivation rec {
     sqlite
     zlib
     fmt
+    jsoncpp
+    icu77
   ]
   ++ flatten (builtins.catAttrs "packages" (builtins.filter (e: e.enable) options));
 
