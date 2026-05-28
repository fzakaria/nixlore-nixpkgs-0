From: "Michael Reilly" <OmnipotentEntity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katago: 1.15.3 -> 1.16.4
Date: Thu, 28 May 2026 20:41:21 +0000
Message-ID: <525345.patch.abc18cbdcbe9@nixpkgs.nixlore.dev>
In-Reply-To: <525345@nixpkgs.nixlore.dev>
References: <525345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525345/commits/abc18cbdcbe9102a86c4c4a84e4baaf1fb9e1d3b
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katago/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/katago/package.nix b/pkgs/by-name/ka/katago/package.nix
index b2536ee3e8a1..30b113517c8d 100644
--- a/pkgs/by-name/ka/katago/package.nix
+++ b/pkgs/by-name/ka/katago/package.nix
@@ -29,10 +29,8 @@ assert lib.assertOneOf "backend" backend [
   "eigen"
 ];
 
-# N.b. older versions of cuda toolkit (e.g. 10) do not support newer versions
-# of gcc.  If you need to use cuda10, please override stdenv with gcc8Stdenv
 let
-  githash = "cd0ed6c0712088ddb901be68189ba7fa1439a9e7";
+  githash = "ba938676d7f42d70950b3a535af2466fb642008c";
   fakegit = writeShellScriptBin "git" "echo ${githash}";
   stdenv' =
     if
@@ -47,13 +45,13 @@ let
 in
 stdenv'.mkDerivation rec {
   pname = "katago";
-  version = "1.15.3";
+  version = "1.16.5";
 
   src = fetchFromGitHub {
     owner = "lightvector";
     repo = "katago";
     rev = "v${version}";
-    sha256 = "sha256-hZc8LlOxnVqJqyqOSIWKv3550QOaGr79xgqsAQ8B8SM=";
+    sha256 = "sha256-+s4JO6+UMyeSHUqyRFEhJD2kmsdhcydanFWjTqxC1Tc=";
   };
 
   nativeBuildInputs = [
