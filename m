From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.curl-cffi: 0.15.0 -> 0.16.0
Date: Wed, 19 Aug 2026 18:15:58 +0000
Message-ID: <554395.patch.b6522e18037f@nixpkgs.nixlore.dev>
In-Reply-To: <554395@nixpkgs.nixlore.dev>
References: <554395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554395/commits/b6522e18037f47ba83af921118a4a2b1db2e9d01
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/curl-cffi/default.nix      |  4 ++--
 .../curl-cffi/use-system-libs.patch           | 23 ++++++++++++-------
 2 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index 1d328148d6e7..a52d1ecdf6eb 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -25,14 +25,14 @@
 }:
 buildPythonPackage rec {
   pname = "curl-cffi";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lexiforest";
     repo = "curl_cffi";
     tag = "v${version}";
-    hash = "sha256-I8rQj28IvLD7HWuog46E0dLFgnWSA6oE4Jyn9Flr7mQ=";
+    hash = "sha256-VqfJS6vztIBIkOW+ZrY7JSiuJsxBBqxRbqeQyWR7bTo=";
   };
 
   patches = [ ./use-system-libs.patch ];
diff --git a/pkgs/development/python-modules/curl-cffi/use-system-libs.patch b/pkgs/development/python-modules/curl-cffi/use-system-libs.patch
index 32ec6be5bfbf..9b912cbaca50 100644
--- a/pkgs/development/python-modules/curl-cffi/use-system-libs.patch
+++ b/pkgs/development/python-modules/curl-cffi/use-system-libs.patch
@@ -1,6 +1,6 @@
 --- a/scripts/build.py
 +++ b/scripts/build.py
-@@ -122,27 +122,8 @@ def get_curl_libraries():
+@@ -182,32 +182,9 @@ def get_curl_libraries():
  ffibuilder = FFI()
  system = platform.system()
  root_dir = Path(__file__).parent.parent
@@ -15,24 +15,31 @@
 -            f"-Wl,-force_load,{static_libs[0]}",
 -            "-lc++",
 -        ]
--    elif system in ("Linux", "Android"):
--        cxx_lib = "-lc++" if is_android else "-lstdc++"
+-    elif is_android:
 -        extra_link_args = [
 -            "-Wl,--whole-archive",
 -            static_libs[0],
 -            "-Wl,--no-whole-archive",
--            cxx_lib,
+-            "-lc++",
 -        ]
--
+-    elif system == "Linux":
+-        extra_link_args = [
+-            "-Wl,--whole-archive",
+-            static_libs[0],
+-            "-Wl,--no-whole-archive",
+-        ]
+ 
 -libraries = get_curl_libraries()
 +libraries = ["curl-impersonate"]
  
  ffibuilder.set_source(
      "curl_cffi._wrapper",
-@@ -160,7 +132,7 @@ ffibuilder.set_source(
-     """,
-     library_dirs=[str(libdir)],
+@@ -218,7 +195,7 @@ ffibuilder.set_source(
+     runtime_library_dirs=(
+         [str(libdir)] if is_dynamic and arch["system"] != "Windows" else []
+     ),
 -    libraries=get_curl_libraries(),
 +    libraries=libraries,
      extra_objects=[],  # linked via extra_link_args
      source_extension=".c",
+     include_dirs=[
