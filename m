From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espeak-ng: fix build
Date: Tue, 07 Oct 2025 08:13:18 +0000
Message-ID: <449408.patch.6b159c041296@nixpkgs.nixlore.dev>
In-Reply-To: <449408@nixpkgs.nixlore.dev>
References: <449408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449408/commits/6b159c041296f723fb015d8f7f8a79376ac74e33
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak-ng/cmake.patch | 10 ++++++++++
 pkgs/applications/audio/espeak-ng/default.nix |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/applications/audio/espeak-ng/cmake.patch

diff --git a/pkgs/applications/audio/espeak-ng/cmake.patch b/pkgs/applications/audio/espeak-ng/cmake.patch
new file mode 100644
index 000000000000..76ad6ec1980e
--- /dev/null
+++ b/pkgs/applications/audio/espeak-ng/cmake.patch
@@ -0,0 +1,10 @@
+diff --git a/src/ucd-tools/CMakeLists.txt b/src/ucd-tools/CMakeLists.txt
+index 8b26757a..41b1a9bd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,3 +1,5 @@
++cmake_minimum_required(VERSION 3.10)
++
+ add_library(ucd STATIC
+   src/case.c
+   src/categories.c
diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index 71aa235bd663..866405357f9f 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -45,6 +45,8 @@ let
     pname = "ucd-tools";
     inherit version src;
 
+    patches = [ ./cmake.patch ];
+
     sourceRoot = "${src.name}/src/ucd-tools";
 
     nativeBuildInputs = [ cmake ];
