From: "Aras14HD" <aras@aras14.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] classicube: 1.3.7 -> 1.3.8
Date: Sun, 01 Mar 2026 13:46:36 +0000
Message-ID: <495520.patch.ed34cd172e8a@nixpkgs.nixlore.dev>
In-Reply-To: <495520@nixpkgs.nixlore.dev>
References: <495520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495520/commits/ed34cd172e8a19d82d701ce85139cc8b3b7918e9
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/classicube/fix-linking.patch | 14 +++++++-------
 pkgs/by-name/cl/classicube/package.nix       |  4 ++--
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cl/classicube/fix-linking.patch b/pkgs/by-name/cl/classicube/fix-linking.patch
index a35d19caaca4..c149d94c2dae 100644
--- a/pkgs/by-name/cl/classicube/fix-linking.patch
+++ b/pkgs/by-name/cl/classicube/fix-linking.patch
@@ -1,14 +1,14 @@
 diff --git a/Makefile b/Makefile
-index a10eb5214..70e2f720e 100644
+index 2dcc31725..8326df3c1 100644
 --- a/Makefile
 +++ b/Makefile
-@@ -55,7 +55,7 @@ endif
+@@ -80,7 +80,7 @@ endif
  
  ifeq ($(PLAT),linux)
- 	CFLAGS  += -DCC_BUILD_ICON
--	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl
-+	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl -lcurl -lopenal
- 	BUILD_DIR = build-linux
- endif
+ 	# -lm may be needed for __builtin_sqrtf (in cases where it isn't replaced by a CPU instruction intrinsic)
+-	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl -lm
++	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl -lm -lcurl -lopenal
+ 	BUILD_DIR = build/linux
  
+ 	# Detect MCST LCC, where -O3 is about equivalent to -O1
 
diff --git a/pkgs/by-name/cl/classicube/package.nix b/pkgs/by-name/cl/classicube/package.nix
index 4076d261d389..a3bbdd2db1f7 100644
--- a/pkgs/by-name/cl/classicube/package.nix
+++ b/pkgs/by-name/cl/classicube/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ClassiCube";
-  version = "1.3.7";
+  version = "1.3.8";
 
   src = fetchFromGitHub {
     owner = "UnknownShadow200";
     repo = "ClassiCube";
     rev = version;
-    sha256 = "sha256-ZITyfxkQB4Jpm2ZsQyM+ouPLqCVmGB7UZRXDSU/BX0k=";
+    sha256 = "sha256-AF4cr3ZXCixwiihS+2ayrzVH5eYShkjlfF0myb2PbHM=";
   };
 
   nativeBuildInputs = [
