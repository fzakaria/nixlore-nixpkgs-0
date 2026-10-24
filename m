From: "360ied" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] classicube: 1.3.8 -> 1.3.9
Date: Sat, 24 Oct 2026 16:53:32 +0000
Message-ID: <578386.patch.87b125c3a222@nixpkgs.nixlore.dev>
In-Reply-To: <578386@nixpkgs.nixlore.dev>
References: <578386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578386/commits/87b125c3a222e03874d58bdce633f8fbf09a80e9
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/classicube/font-location.patch | 9 +++------
 pkgs/by-name/cl/classicube/package.nix         | 6 +++---
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cl/classicube/font-location.patch b/pkgs/by-name/cl/classicube/font-location.patch
index bb7d383236f5..27a5430b0936 100644
--- a/pkgs/by-name/cl/classicube/font-location.patch
+++ b/pkgs/by-name/cl/classicube/font-location.patch
@@ -1,16 +1,13 @@
 diff --git a/src/Platform_Posix.c b/src/Platform_Posix.c
-index bca992d..3540afa 100644
 --- a/src/Platform_Posix.c
 +++ b/src/Platform_Posix.c
-@@ -440,9 +440,8 @@ void Platform_LoadSysFonts(void) {
- 		String_FromConst("/Library/Fonts")
+@@ -665,8 +665,7 @@
  	};
  #else
--	static const cc_string dirs[] = {
+ 	static const cc_string dirs[] = {
 -		String_FromConst("/usr/share/fonts"),
 -		String_FromConst("/usr/local/share/fonts")
-+	static const cc_string dirs[] = {
 +		String_FromConst("%NIXPKGS_FONT_PATH%")
  	};
  #endif
- 	for (i = 0; i < Array_Elems(dirs); i++) {
+ 	for (i = 0; i < Array_Elems(dirs); i++) 
diff --git a/pkgs/by-name/cl/classicube/package.nix b/pkgs/by-name/cl/classicube/package.nix
index 2c78585488b2..171a03bfa04d 100644
--- a/pkgs/by-name/cl/classicube/package.nix
+++ b/pkgs/by-name/cl/classicube/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ClassiCube";
-  version = "1.3.8";
+  version = "1.3.9";
 
   src = fetchFromGitHub {
     owner = "ClassiCube";
     repo = "ClassiCube";
     tag = finalAttrs.version;
-    hash = "sha256-AF4cr3ZXCixwiihS+2ayrzVH5eYShkjlfF0myb2PbHM=";
+    hash = "sha256-UIqYo2nyrt89fv0/aBRLtowrvXMt1H7F66sF/Xf4iNY=";
   };
 
   nativeBuildInputs = [
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '%NIXPKGS_FONT_PATH%' "${finalAttrs.font_path}"
     # For some reason, the Makefile doesn't link
     # with libcurl and openal when ClassiCube requires them.
-    substituteInPlace Makefile \
+    substituteInPlace misc/makefiles/linux.mk \
       --replace-fail '-lX11 -lXi -lpthread -lGL -ldl -lm' \
                      '-lX11 -lXi -lpthread -lGL -ldl -lm -lcurl -lopenal'
   '';
