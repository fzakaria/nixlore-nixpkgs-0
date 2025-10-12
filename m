From: "Ben Edwards" <ben@artfuldodge.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix CMake4 break
Date: Sun, 12 Oct 2025 16:09:59 +0000
Message-ID: <451383.patch.feb148571c54@nixpkgs.nixlore.dev>
In-Reply-To: <451383@nixpkgs.nixlore.dev>
References: <451383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451383/commits/feb148571c54dc175ed53e9fd0267b3102401cf0
X-GitHub-Login: benjumanji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch taken from upstream.
---
 .../libcprime/0002-Edit-CMakeLists.txt.patch  | 23 +++++++++++++++++++
 .../cubocore-packages/libcprime/default.nix   |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/misc/cubocore-packages/libcprime/0002-Edit-CMakeLists.txt.patch

diff --git a/pkgs/applications/misc/cubocore-packages/libcprime/0002-Edit-CMakeLists.txt.patch b/pkgs/applications/misc/cubocore-packages/libcprime/0002-Edit-CMakeLists.txt.patch
new file mode 100644
index 000000000000..0fa62f6a9f6e
--- /dev/null
+++ b/pkgs/applications/misc/cubocore-packages/libcprime/0002-Edit-CMakeLists.txt.patch
@@ -0,0 +1,23 @@
+From 505931e9634d1b55ea97bdaa0f68dcd51faaea39 Mon Sep 17 00:00:00 2001
+From: rahmanshaber <rahmanshaber@yahoo.com>
+Date: Mon, 31 Mar 2025 18:04:16 +0000
+Subject: [PATCH] Edit CMakeLists.txt
+
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b2a4381..02c94c2 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,5 +1,5 @@
+ project( cprime )
+-cmake_minimum_required( VERSION 3.3 )
++cmake_minimum_required( VERSION 3.16 )
+ 
+ set( PROJECT_VERSION 5.0.0 )
+ set( PROJECT_VERSION_MAJOR 5 )
+-- 
+GitLab
+
diff --git a/pkgs/applications/misc/cubocore-packages/libcprime/default.nix b/pkgs/applications/misc/cubocore-packages/libcprime/default.nix
index 28f426b274b1..49e501af6060 100644
--- a/pkgs/applications/misc/cubocore-packages/libcprime/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/libcprime/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./0001-fix-application-dirs.patch
+    ./0002-Edit-CMakeLists.txt.patch
   ];
 
   nativeBuildInputs = [
