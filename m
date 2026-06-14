From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.curl-cffi: 0.14.0 -> 0.15.0
Date: Sun, 14 Jun 2026 00:12:24 +0000
Message-ID: <531500.patch.4985af20df0a@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/4985af20df0af9470bfbbab6dfe994e7d84bbaac
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/curl-cffi/default.nix      |  6 ++-
 .../curl-cffi/use-system-libs.patch           | 37 ++++++++++++++-----
 2 files changed, 31 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index 223cfb0c1918..228e8037b203 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -11,6 +11,7 @@
   cryptography,
   fastapi,
   httpx,
+  litestar,
   proxy-py,
   pytest-asyncio,
   pytest-trio,
@@ -23,14 +24,14 @@
 }:
 buildPythonPackage rec {
   pname = "curl-cffi";
-  version = "0.14.0";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lexiforest";
     repo = "curl_cffi";
     tag = "v${version}";
-    hash = "sha256-5Q9oHAOjefihxj6xU1UGVTl6Ib31XqhrxLtOgI5VABs=";
+    hash = "sha256-I8rQj28IvLD7HWuog46E0dLFgnWSA6oE4Jyn9Flr7mQ=";
   };
 
   patches = [ ./use-system-libs.patch ];
@@ -55,6 +56,7 @@ buildPythonPackage rec {
     cryptography
     fastapi
     httpx
+    litestar
     proxy-py
     pytest-asyncio
     pytest-trio
diff --git a/pkgs/development/python-modules/curl-cffi/use-system-libs.patch b/pkgs/development/python-modules/curl-cffi/use-system-libs.patch
index 6d30a47f0382..32ec6be5bfbf 100644
--- a/pkgs/development/python-modules/curl-cffi/use-system-libs.patch
+++ b/pkgs/development/python-modules/curl-cffi/use-system-libs.patch
@@ -1,21 +1,38 @@
 --- a/scripts/build.py
 +++ b/scripts/build.py
-@@ -141,7 +141,6 @@ def get_curl_libraries():
+@@ -122,27 +122,8 @@ def get_curl_libraries():
  ffibuilder = FFI()
  system = platform.system()
  root_dir = Path(__file__).parent.parent
 -download_libcurl()
- 
+-
+-# With mega archive, we only have one to link
+-static_libs = get_curl_archives()
+ extra_link_args = []
+-if is_static:
+-    if system == "Darwin":
+-        extra_link_args = [
+-            f"-Wl,-force_load,{static_libs[0]}",
+-            "-lc++",
+-        ]
+-    elif system in ("Linux", "Android"):
+-        cxx_lib = "-lc++" if is_android else "-lstdc++"
+-        extra_link_args = [
+-            "-Wl,--whole-archive",
+-            static_libs[0],
+-            "-Wl,--no-whole-archive",
+-            cxx_lib,
+-        ]
+-
+-libraries = get_curl_libraries()
++libraries = ["curl-impersonate"]
  
  ffibuilder.set_source(
-@@ -150,9 +149,7 @@ ffibuilder.set_source(
-         #include "shim.h"
+     "curl_cffi._wrapper",
+@@ -160,7 +132,7 @@ ffibuilder.set_source(
      """,
-     # FIXME from `curl-impersonate`
+     library_dirs=[str(libdir)],
 -    libraries=get_curl_libraries(),
--    extra_objects=get_curl_archives(),
--    library_dirs=[arch["libdir"]],
-+    libraries=["curl-impersonate"],
++    libraries=libraries,
+     extra_objects=[],  # linked via extra_link_args
      source_extension=".c",
-     include_dirs=[
-         str(root_dir / "include"),
