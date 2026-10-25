From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tamatool: 0.1 -> 1.0
Date: Sun, 25 Oct 2026 10:46:56 +0000
Message-ID: <578747.patch.e9af59a3e42f@nixpkgs.nixlore.dev>
In-Reply-To: <578747@nixpkgs.nixlore.dev>
References: <578747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578747/commits/e9af59a3e42f85d3b106d60c4b77c7e5c07cd597
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tamatool/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/tamatool/package.nix b/pkgs/by-name/ta/tamatool/package.nix
index a3bff9f0feac..19e86cdc6148 100644
--- a/pkgs/by-name/ta/tamatool/package.nix
+++ b/pkgs/by-name/ta/tamatool/package.nix
@@ -14,13 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tamatool";
-  version = "0.1";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "jcrona";
     repo = "tamatool";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-VDmpIBuMWg3TwfCf9J6/bi/DaWip6ESAQWvGh2SH+A8=";
+    # New versions are not tagged
+    rev = "6941aab9dd54f72b33a3251679edfcc87dcadf8d";
+    hash = "sha256-lHKGV+AuD0wBBJP2IIo48/DJVVSQupY8rBJTYXdheX0=";
     fetchSubmodules = true;
   };
 
@@ -29,9 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
   #   program directory (it's immutable!)
   postPatch = ''
     substituteInPlace src/tamatool.c \
-      --replace '#define RES_PATH'          "#define RES_PATH         \"$out/share/tamatool/res\"          //" \
-      --replace '#define ROM_PATH'          "#define ROM_PATH         \"$out/share/tamatool/rom.bin\"      //" \
-      --replace '#define ROM_NOT_FOUND_MSG' '#define ROM_NOT_FOUND_MSG "You need to use the --rom option!" //'
+      --replace-fail '#define RES_PATH'          "#define RES_PATH         \"$out/share/tamatool/res\"          //" \
+      --replace-fail '#define ROM_PATH'          "#define ROM_PATH         \"$out/share/tamatool/rom.bin\"      //" \
+      --replace-fail '#define ROM_NOT_FOUND_MSG' '#define ROM_NOT_FOUND_MSG "You need to use the --rom option!" //'
   '';
 
   nativeBuildInputs = [
