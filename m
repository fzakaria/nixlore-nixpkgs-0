From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] vcpkg-tool: 2025-12-16 -> 2026-04-08
Date: Thu, 16 Apr 2026 19:11:14 +0000
Message-ID: <510690.patch.5a1dd946dc14@nixpkgs.nixlore.dev>
In-Reply-To: <510690@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690/commits/5a1dd946dc1464d9144c877c0a9975f4893d98a5
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vc/vcpkg-tool/change-lock-location.patch     | 14 --------------
 pkgs/by-name/vc/vcpkg-tool/package.nix           | 11 ++++++-----
 .../vcpkg-tool/read-bundle-info-from-root.patch  | 16 ++++++++--------
 3 files changed, 14 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/vc/vcpkg-tool/change-lock-location.patch

diff --git a/pkgs/by-name/vc/vcpkg-tool/change-lock-location.patch b/pkgs/by-name/vc/vcpkg-tool/change-lock-location.patch
deleted file mode 100644
index c4dc4c63c257..000000000000
--- a/pkgs/by-name/vc/vcpkg-tool/change-lock-location.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/vcpkg/vcpkgpaths.cpp b/src/vcpkg/vcpkgpaths.cpp
-index bb07a8fe..7dcf9c9b 100644
---- a/src/vcpkg/vcpkgpaths.cpp
-+++ b/src/vcpkg/vcpkgpaths.cpp
-@@ -607,7 +607,8 @@ namespace vcpkg
-                         lock_taking_context = &wdc;
-                     }
- 
--                    const auto vcpkg_root_file = root / ".vcpkg-root";
-+                    fs.create_directories(Path{"/tmp/vcpkg"}, VCPKG_LINE_INFO);
-+                    const auto vcpkg_root_file = Path{"/tmp/vcpkg"} / Hash::get_string_sha256(root.c_str());
-                     if (args.wait_for_lock.value_or(false))
-                     {
-                         file_lock_handle = fs.take_exclusive_file_lock(*lock_taking_context, vcpkg_root_file);
diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index 59e618a9cf55..0b2c1e62c991 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -7,7 +7,7 @@
   cmake,
   cmakerc,
   curl,
-  fmt_11,
+  fmt,
   git,
   gzip,
   meson,
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vcpkg-tool";
-  version = "2025-12-16";
+  version = "2026-04-08";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vcpkg-tool";
     rev = finalAttrs.version;
-    hash = "sha256-EnKfeWRiqWVFbGc2QNT9YQHs+dlXvvri9FPVxpxpphM=";
+    hash = "sha256-+pS+VnT6WPHJi5L7qPkGczosIVdyiQsXmniEGdLuCFY=";
   };
 
   nativeBuildInputs = [
@@ -40,17 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cmakerc
-    fmt_11
+    curl
+    fmt
   ];
 
   patches = [
-    ./change-lock-location.patch
     ./read-bundle-info-from-root.patch
   ];
 
   cmakeFlags = [
     "-DVCPKG_DEPENDENCY_EXTERNAL_FMT=ON"
     "-DVCPKG_DEPENDENCY_CMAKERC=ON"
+    "-DVCPKG_LIBCURL_DLSYM=OFF"
   ];
 
   vcpkgWrapper =
diff --git a/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch b/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch
index cc9e3bc9ef9a..e198289107b3 100644
--- a/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch
+++ b/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch
@@ -1,8 +1,8 @@
 diff --git a/include/vcpkg/vcpkgpaths.h b/include/vcpkg/vcpkgpaths.h
-index 90fd4d09..ebc6342b 100644
+index a1287c6..4b442ce 100644
 --- a/include/vcpkg/vcpkgpaths.h
 +++ b/include/vcpkg/vcpkgpaths.h
-@@ -28,6 +28,8 @@
+@@ -31,6 +31,8 @@
  
  namespace vcpkg
  {
@@ -12,10 +12,10 @@ index 90fd4d09..ebc6342b 100644
      {
          ZStringView name;
 diff --git a/src/vcpkg.cpp b/src/vcpkg.cpp
-index 2b62cb55..d7b8ead5 100644
+index b696e08..ad87083 100644
 --- a/src/vcpkg.cpp
 +++ b/src/vcpkg.cpp
-@@ -296,7 +296,8 @@ int main(const int argc, const char* const* const argv)
+@@ -306,7 +306,8 @@ int main(const int argc, const char* const* const argv)
          Debug::println("To include the environment variables in debug output, pass --debug-env");
      }
      args.check_feature_flag_consistency();
@@ -26,10 +26,10 @@ index 2b62cb55..d7b8ead5 100644
      bool to_enable_metrics = true;
      {
 diff --git a/src/vcpkg/vcpkgpaths.cpp b/src/vcpkg/vcpkgpaths.cpp
-index 77e107f5..132050ba 100644
+index f8f4e7b..7466c74 100644
 --- a/src/vcpkg/vcpkgpaths.cpp
 +++ b/src/vcpkg/vcpkgpaths.cpp
-@@ -518,6 +518,11 @@ namespace
+@@ -538,6 +538,11 @@ namespace
  
  namespace vcpkg
  {
@@ -38,6 +38,6 @@ index 77e107f5..132050ba 100644
 +        return determine_root(fs, original_cwd, args);
 +    }
 +
-     Path InstalledPaths::listfile_path(const BinaryParagraph& pgh) const
+     void InstalledPaths::create_directories(const Filesystem& fs) const
      {
-         return this->vcpkg_dir_info() / (pgh.fullstem() + ".list");
+         fs.create_directories(root(), VCPKG_LINE_INFO);
