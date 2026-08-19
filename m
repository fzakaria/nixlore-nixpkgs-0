From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.curl-cffi: 0.15.0 -> 0.16.0
Date: Wed, 19 Aug 2026 21:54:44 +0000
Message-ID: <554482.patch.6b7d409df97e@nixpkgs.nixlore.dev>
In-Reply-To: <554482@nixpkgs.nixlore.dev>
References: <554482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554482/commits/6b7d409df97e10ad131efc77ddb7163e53b8f6f0
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/curl-cffi/default.nix      | 18 +++++++--------
 .../curl-cffi/use-system-libs.patch           | 23 ++++++++++++-------
 2 files changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index 90f0574cd578..a7cb72c848d9 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -16,8 +16,10 @@
   pytest-asyncio,
   pytest-trio,
   pytestCheckHook,
+  python,
   python-multipart,
   rich,
+  stdenv,
   trustme,
   uvicorn,
   websockets,
@@ -25,14 +27,14 @@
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
@@ -50,6 +52,11 @@ buildPythonPackage rec {
     rich
   ];
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -add_rpath "${curl-impersonate}/lib" \
+      $out/${python.sitePackages}/curl_cffi/_wrapper.abi3.so
+  '';
+
   pythonImportsCheck = [ "curl_cffi" ];
 
   nativeCheckInputs = [
@@ -91,13 +98,6 @@ buildPythonPackage rec {
     "tests/unittest/test_websockets.py::on_message"
     "tests/unittest/test_websockets.py::test_on_data_callback"
     "tests/unittest/test_websockets.py::test_hello_twice_async"
-
-    # Fails on newer versions of http3
-    # remove once 0.16.0 is merged
-    "tests/unittest/test_async_session.py::test_verify"
-    "tests/unittest/test_curl.py::test_verify"
-    "tests/unittest/test_requests.py::test_verify"
-    "tests/unittest/test_requests.py::test_delete_cookies"
   ];
 
   disabledTests = [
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
