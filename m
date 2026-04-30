From: "Thierry Hammer" <freddymaerz@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] john: rolling-2404 -> rolling-2604
Date: Thu, 30 Apr 2026 18:29:19 +0000
Message-ID: <515122.patch.538ab9caf00a@nixpkgs.nixlore.dev>
In-Reply-To: <515122@nixpkgs.nixlore.dev>
References: <515122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515122/commits/538ab9caf00a19ebf5f1c6e252a94645ba0c7dd1
X-GitHub-Login: therealhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/opencl.patch | 4 ++--
 pkgs/by-name/jo/john/package.nix  | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/jo/john/opencl.patch b/pkgs/by-name/jo/john/opencl.patch
index 575bfa82638b..0e9d998b7c19 100644
--- a/pkgs/by-name/jo/john/opencl.patch
+++ b/pkgs/by-name/jo/john/opencl.patch
@@ -6,12 +6,12 @@ index 790705330..2acedbc56 100755
  
  	/* Names to try to load */
  	const char * const opencl_names[] = {
+-		"libOpenCL.so.1",	/* Linux/others */
 -		"libOpenCL.so",		/* Linux/others, hack via "development" sub-package's symlink */
 -		"OpenCL",		/* _WIN */
 -		"/System/Library/Frameworks/OpenCL.framework/OpenCL", /* __APPLE__ */
 -		"opencl.dll",		/* __CYGWIN__ */
--		"cygOpenCL-1.dll",	/* __CYGWIN__ */
--		"libOpenCL.so.1"	/* Linux/others, no "development" sub-package installed */
+-		"cygOpenCL-1.dll"	/* __CYGWIN__ */
 +		"@ocl_icd@/lib/libOpenCL.so"	/* NixOS */
  	};
  
diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index 3e6702862af4..9b57e0540461 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation {
   pname = "john";
-  version = "rolling-2404";
+  version = "rolling-2604";
 
   src = fetchFromGitHub {
     owner = "openwall";
     repo = "john";
-    rev = "f9fedd238b0b1d69181c1fef033b85c787e96e57";
-    hash = "sha256-XMT5Sbp2XrAnfTHxXyJdw0kA/ZtfOiYrX/flCFLHJ6s=";
+    rev = "f514ece8ec4ae5e38ad75aaa322eac86d73dcd76";
+    hash = "sha256-Fzt9KnMFBTdPpQMSlXe/zG9LMylAZnC6uzU4yJ6HSUk=";
   };
 
   patches = lib.optionals withOpenCL [
