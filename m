From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] processing: Drop patch that is no longer necessary
Date: Sun, 23 Nov 2025 11:22:01 +0000
Message-ID: <464235.patch.6831ca6f1106@nixpkgs.nixlore.dev>
In-Reply-To: <464235@nixpkgs.nixlore.dev>
References: <464235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464235/commits/6831ca6f110612eb07299d536683ec398c5e00cf
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/processing/disable-revision-check.patch      | 13 -------------
 pkgs/by-name/pr/processing/package.nix              |  7 +------
 2 files changed, 1 insertion(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/pr/processing/disable-revision-check.patch

diff --git a/pkgs/by-name/pr/processing/disable-revision-check.patch b/pkgs/by-name/pr/processing/disable-revision-check.patch
deleted file mode 100644
index 3a0abbcb8339..000000000000
--- a/pkgs/by-name/pr/processing/disable-revision-check.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/build/build.xml b/build/build.xml
-index 8ad556c11..e61b6ae45 100644
---- a/build/build.xml
-+++ b/build/build.xml
-@@ -453,8 +453,6 @@
- 
-     <!-- the revision.base property won't be set
-          if $revision wasn't found... -->
--    <fail unless="revision.correct"
--          message="Fix revision number in Base.java" />
-   </target>
- 
- 
diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
index 01573a7ab31a..247edf91a898 100644
--- a/pkgs/by-name/pr/processing/package.nix
+++ b/pkgs/by-name/pr/processing/package.nix
@@ -71,12 +71,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-u2wQl/VGCNJPd+k3DX2eW7gkA/RARMTSNGcoQuS/Oh8=";
   };
 
-  # Processing did not update the todo.txt file before tagging this release, so
-  # the "revision-check" Ant target fails.
-  patches = [
-    ./disable-revision-check.patch
-    ./fix-ant-build.patch
-  ];
+  patches = [ ./fix-ant-build.patch ];
 
   nativeBuildInputs = [
     ant
