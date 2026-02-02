From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haxePackages.*: set pname
Date: Mon, 02 Feb 2026 23:36:26 +0000
Message-ID: <486420.patch.fdc1d4c455f7@nixpkgs.nixlore.dev>
In-Reply-To: <486420@nixpkgs.nixlore.dev>
References: <486420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486420/commits/fdc1d4c455f757be1037f5940f6e44e167f4176d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 0a50f31a6be4..609a13602b17 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -43,7 +43,8 @@ let
     stdenv.mkDerivation (
       attrs
       // {
-        name = "${libname}-${version}";
+        pname = libname;
+        inherit version;
 
         buildInputs = (attrs.buildInputs or [ ]) ++ [
           haxe
