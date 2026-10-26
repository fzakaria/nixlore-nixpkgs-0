From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: 3.27.1 -> 3.28.0
Date: Mon, 26 Oct 2026 21:00:34 +0000
Message-ID: <579391.patch.6b3eaba7fdc0@nixpkgs.nixlore.dev>
In-Reply-To: <579391@nixpkgs.nixlore.dev>
References: <579391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579391/commits/6b3eaba7fdc018ba65467d5b72eed7814a7c9380
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://valgrind.org/docs/manual/dist.news.html
---
 pkgs/by-name/va/valgrind/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 9997597c3e11..1ff9b06ef834 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -12,14 +12,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valgrind";
-  version = "3.27.1";
+  version = "3.28.0";
 
   src = fetchurl {
     url = "https://sourceware.org/pub/valgrind/valgrind-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-XViRUuuAccAv6rjOarcZ5DGh+8PisXAPVDJjKouSZNw=";
+    hash = "sha256-n3oY0SjwXTqA/qU+aVPzSq1yAKQlzq7kYJmop5in3Zw=";
   };
 
   patches = [
+    # i686 test fix
+    (fetchpatch {
+      name = "i686-test.patch";
+      url = "https://sourceware.org/git/?p=valgrind.git;a=patch;h=492dde29d21760699ee6d0d7aa0a87e0de57d76e";
+      excludes = [ "NEWS" ];
+      hash = "sha256-WfkLKR/h1J1NBHUFv0rlfhuWP4mc3SsQzTnTo7ij9Ps=";
+    })
+
     # Fix checks on Musl.
     # https://bugs.kde.org/show_bug.cgi?id=453929
     (fetchpatch {
@@ -31,11 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://bugsfiles.kde.org/attachment.cgi?id=186451";
       hash = "sha256-IGmyHwwGoy00hcz3XxQSDcwcU8zHLBJ9dfqTvWDQ520=";
     })
-    (fetchpatch {
-      name = "reallocarray-test-musl.patch";
-      url = "https://sourceware.org/git/?p=valgrind.git;a=patch;h=991961ece87e4cdc0771a05c956c55baa437bb07";
-      hash = "sha256-U16384rLXMhLE5Em9z8FKYbshPlnq8l9ejC2+epL7M4=";
-    })
 
     # Fix build on armv7l.
     # see also https://bugs.kde.org/show_bug.cgi?id=454346
