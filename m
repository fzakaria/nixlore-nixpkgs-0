From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zdbsp: fix build with cmake4
Date: Sun, 12 Oct 2025 13:24:45 +0000
Message-ID: <451343.patch.f5fc9de5a324@nixpkgs.nixlore.dev>
In-Reply-To: <451343@nixpkgs.nixlore.dev>
References: <451343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451343/commits/f5fc9de5a32414f05484ea926d95270c4594b41c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zd/zdbsp/fix-cmake-version.patch | 10 ++++++++++
 pkgs/by-name/zd/zdbsp/package.nix             |  5 +++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/zd/zdbsp/fix-cmake-version.patch

diff --git a/pkgs/by-name/zd/zdbsp/fix-cmake-version.patch b/pkgs/by-name/zd/zdbsp/fix-cmake-version.patch
new file mode 100644
index 000000000000..bcdd0faa8b7f
--- /dev/null
+++ b/pkgs/by-name/zd/zdbsp/fix-cmake-version.patch
@@ -0,0 +1,10 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b0ac4c0..fa681a9 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required( VERSION 2.4 )
++cmake_minimum_required( VERSION 2.4...4.0.2 )
+ if( COMMAND cmake_policy )
+ 	cmake_policy( SET CMP0003 NEW )
+ endif( COMMAND cmake_policy )
diff --git a/pkgs/by-name/zd/zdbsp/package.nix b/pkgs/by-name/zd/zdbsp/package.nix
index bef477e1fc15..f5d31d58702d 100644
--- a/pkgs/by-name/zd/zdbsp/package.nix
+++ b/pkgs/by-name/zd/zdbsp/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
     stripRoot = false;
   };
 
+  patches = [
+    # https://github.com/rheit/zdbsp/pull/7
+    ./fix-cmake-version.patch
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
