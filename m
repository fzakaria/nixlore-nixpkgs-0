From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yt-dlp: pin curl-cffi at v0.14.0
Date: Fri, 05 Jun 2026 21:00:20 +0000
Message-ID: <528578.patch.9bd0756e2c11@nixpkgs.nixlore.dev>
In-Reply-To: <528578@nixpkgs.nixlore.dev>
References: <528578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528578/commits/9bd0756e2c110c7187e3b060a61caf33407b9d72
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not support curl-cffi 0.15.0 https://github.com/yt-dlp/yt-dlp/pull/14955
---
 pkgs/by-name/yt/yt-dlp/package.nix           | 36 +++++++++++++++++++-
 pkgs/by-name/yt/yt-dlp/use-system-libs.patch | 21 ++++++++++++
 2 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/yt/yt-dlp/use-system-libs.patch

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 9beb3ddae167..086ef4160db5 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -25,8 +25,42 @@
   bun,
   quickjs,
   quickjs-ng,
+
+  # for pinned curl-cffi
+  curl-impersonate,
 }:
 
+let
+  curl-cffi_14 = python3Packages.buildPythonPackage (finalAttrs: {
+    pname = "curl-cffi";
+    version = "0.14.0";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "lexiforest";
+      repo = "curl_cffi";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-5Q9oHAOjefihxj6xU1UGVTl6Ib31XqhrxLtOgI5VABs=";
+    };
+
+    patches = [ ./use-system-libs.patch ];
+
+    buildInputs = [ curl-impersonate ];
+
+    build-system = [
+      python3Packages.cffi
+      python3Packages.setuptools
+    ];
+
+    dependencies = [
+      python3Packages.cffi
+      python3Packages.certifi
+    ];
+
+    pythonImportsCheck = [ "curl_cffi" ];
+    doCheck = false;
+  });
+in
 python3Packages.buildPythonApplication rec {
   pname = "yt-dlp";
   # The websites yt-dlp deals with are a very moving target. That means that
@@ -78,7 +112,7 @@ python3Packages.buildPythonApplication rec {
       websockets
       yt-dlp-ejs # keep pinned version in sync!
     ];
-    curl-cffi = [ python3Packages.curl-cffi ];
+    curl-cffi = [ curl-cffi_14 ];
     secretstorage = with python3Packages; [
       cffi
       secretstorage
diff --git a/pkgs/by-name/yt/yt-dlp/use-system-libs.patch b/pkgs/by-name/yt/yt-dlp/use-system-libs.patch
new file mode 100644
index 000000000000..6d30a47f0382
--- /dev/null
+++ b/pkgs/by-name/yt/yt-dlp/use-system-libs.patch
@@ -0,0 +1,21 @@
+--- a/scripts/build.py
++++ b/scripts/build.py
+@@ -141,7 +141,6 @@ def get_curl_libraries():
+ ffibuilder = FFI()
+ system = platform.system()
+ root_dir = Path(__file__).parent.parent
+-download_libcurl()
+ 
+ 
+ ffibuilder.set_source(
+@@ -150,9 +149,7 @@ ffibuilder.set_source(
+         #include "shim.h"
+     """,
+     # FIXME from `curl-impersonate`
+-    libraries=get_curl_libraries(),
+-    extra_objects=get_curl_archives(),
+-    library_dirs=[arch["libdir"]],
++    libraries=["curl-impersonate"],
+     source_extension=".c",
+     include_dirs=[
+         str(root_dir / "include"),
