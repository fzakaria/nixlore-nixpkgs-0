From: "Guillaume Racicot" <dev@gracicot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vcpkg-tool: 2025-12-05 -> 2025-12-16
Date: Sun, 22 Feb 2026 20:57:51 +0000
Message-ID: <493132.patch.eb6200d58ccd@nixpkgs.nixlore.dev>
In-Reply-To: <493132@nixpkgs.nixlore.dev>
References: <493132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493132/commits/eb6200d58ccd374f4aece9dcf3551efdd60c00bc
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/vc/vcpkg-tool/change-lock-location.patch | 12 ++++++------
 pkgs/by-name/vc/vcpkg-tool/package.nix               |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/vc/vcpkg-tool/change-lock-location.patch b/pkgs/by-name/vc/vcpkg-tool/change-lock-location.patch
index d3cf8e0f8137..c4dc4c63c257 100644
--- a/pkgs/by-name/vc/vcpkg-tool/change-lock-location.patch
+++ b/pkgs/by-name/vc/vcpkg-tool/change-lock-location.patch
@@ -1,14 +1,14 @@
 diff --git a/src/vcpkg/vcpkgpaths.cpp b/src/vcpkg/vcpkgpaths.cpp
-index 3f588c21..e6f2bbed 100644
+index bb07a8fe..7dcf9c9b 100644
 --- a/src/vcpkg/vcpkgpaths.cpp
 +++ b/src/vcpkg/vcpkgpaths.cpp
-@@ -579,7 +579,8 @@ namespace vcpkg
-                 if (!args.do_not_take_lock)
-                 {
-                     std::error_code ec;
+@@ -607,7 +607,8 @@ namespace vcpkg
+                         lock_taking_context = &wdc;
+                     }
+ 
 -                    const auto vcpkg_root_file = root / ".vcpkg-root";
 +                    fs.create_directories(Path{"/tmp/vcpkg"}, VCPKG_LINE_INFO);
 +                    const auto vcpkg_root_file = Path{"/tmp/vcpkg"} / Hash::get_string_sha256(root.c_str());
                      if (args.wait_for_lock.value_or(false))
                      {
-                         file_lock_handle = fs.take_exclusive_file_lock(vcpkg_root_file, ec);
+                         file_lock_handle = fs.take_exclusive_file_lock(*lock_taking_context, vcpkg_root_file);
diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index 21ae69da0b79..41b9d0adce1f 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vcpkg-tool";
-  version = "2025-12-05";
+  version = "2025-12-16";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vcpkg-tool";
     rev = finalAttrs.version;
-    hash = "sha256-Sl9xs4WkydcRd5NGFGEoQEx2o+g+KAGn4UPtQ1dPpoY=";
+    hash = "sha256-EnKfeWRiqWVFbGc2QNT9YQHs+dlXvvri9FPVxpxpphM=";
   };
 
   nativeBuildInputs = [
