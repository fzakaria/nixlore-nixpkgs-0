From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jansson: 2.15.0 -> 2.15.1
Date: Sat, 05 Sep 2026 03:06:42 +0000
Message-ID: <560093.patch.e25057c06c8c@nixpkgs.nixlore.dev>
In-Reply-To: <560093@nixpkgs.nixlore.dev>
References: <560093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560093/commits/e25057c06c8c7626c019b179614675e945d6c8f2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/akheron/jansson/blob/v2.15.1/CHANGES
diff: https://github.com/akheron/jansson/compare/v2.15.0..v2.15.1
---
 pkgs/by-name/ja/jansson/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ja/jansson/package.nix b/pkgs/by-name/ja/jansson/package.nix
index 41ed3cfde9c7..78847091d09d 100644
--- a/pkgs/by-name/ja/jansson/package.nix
+++ b/pkgs/by-name/ja/jansson/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jansson";
-  version = "2.15.0";
+  version = "2.15.1";
 
   outputs = [
     "dev"
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "akheron";
     repo = "jansson";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s7g1QvJjl9LsWw+VZsTQHCoEgw2Ad9+8V0b2NFml5rw=";
+    hash = "sha256-iOOZyrNlCbibT7qozH7B2RjAgG9yv+B2ldAaz8U6IhQ=";
   };
 
   nativeBuildInputs = [
@@ -34,13 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # networkmanager relies on libjansson.so:
     #   https://github.com/NixOS/nixpkgs/pull/176302#issuecomment-1150239453
-    "-DJANSSON_BUILD_SHARED_LIBS=${if stdenv.hostPlatform.isStatic then "OFF" else "ON"}"
-
-    # Fix the build with CMake 4.
-    #
-    # Remove on next release; upstream fix is coupled with additional
-    # changes in <https://github.com/akheron/jansson/pull/692>.
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
+    (lib.cmakeBool "JANSSON_BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
   postFixup = ''
