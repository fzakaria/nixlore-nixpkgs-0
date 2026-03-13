From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] apache-orc: fix linking against abseil libraries
Date: Fri, 13 Mar 2026 05:43:09 +0000
Message-ID: <499475.patch.180b26240737@nixpkgs.nixlore.dev>
In-Reply-To: <499475@nixpkgs.nixlore.dev>
References: <499475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499475/commits/180b26240737a9d74582effc5e157e7f6c29e9db
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Orc's CMake declarations do not correctly attempt to link in abseil, so
we add the relevant library they need. Without these, we get errors
like:

```
<store path>/bin/ld: <store path>/lib/libabsl_raw_hash-set.so.2601.0.0:
error adding symbols: DSO missing from command line
```
---
 pkgs/by-name/ap/apache-orc/cmake-link-abseil.patch | 12 ++++++++++++
 pkgs/by-name/ap/apache-orc/package.nix             |  9 +++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/ap/apache-orc/cmake-link-abseil.patch

diff --git a/pkgs/by-name/ap/apache-orc/cmake-link-abseil.patch b/pkgs/by-name/ap/apache-orc/cmake-link-abseil.patch
new file mode 100644
index 000000000000..4c1416901f02
--- /dev/null
+++ b/pkgs/by-name/ap/apache-orc/cmake-link-abseil.patch
@@ -0,0 +1,12 @@
+diff --git a/tools/src/CMakeLists.txt b/tools/src/CMakeLists.txt
+index 81e2da6f19..cdb809aed9 100644
+--- a/tools/src/CMakeLists.txt
++++ b/tools/src/CMakeLists.txt
+@@ -64,6 +64,7 @@
+ target_link_libraries (orc-metadata
+   orc-tools-common
+   orc::protobuf
++  absl::raw_hash_set
+   )
+ 
+  add_executable (orc-statistics
diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
index 6da289372c7d..86146a938cb6 100644
--- a/pkgs/by-name/ap/apache-orc/package.nix
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -36,6 +36,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QQdRzwmUF1Qwxg53kJv1Q6yFuHqSrLYwUxKt+6wK9Hs=";
   };
 
+  patches = [
+    # Orc's CMake declarations do not correctly attempt to link in abseil,
+    # so we add the relevant library they need. Without these, we get errors
+    # like:
+    # <store path>/bin/ld: <store path>/lib/libabsl_raw_hash-set.so.2601.0.0:
+    # error adding symbols: DSO missing from command line
+    ./cmake-link-abseil.patch
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
