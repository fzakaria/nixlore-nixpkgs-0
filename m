From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amd-blis: add patch to make output reproducible
Date: Wed, 01 Oct 2025 11:30:09 +0000
Message-ID: <447706.patch.4ae04e17c9a0@nixpkgs.nixlore.dev>
In-Reply-To: <447706@nixpkgs.nixlore.dev>
References: <447706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447706/commits/4ae04e17c9a0fc7d053894fdec9c09984162c368
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the datestamt to SOURCE_DATE_EPOCH
---
 pkgs/by-name/am/amd-blis/build-date.patch | 13 +++++++++++++
 pkgs/by-name/am/amd-blis/package.nix      |  5 +++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/am/amd-blis/build-date.patch

diff --git a/pkgs/by-name/am/amd-blis/build-date.patch b/pkgs/by-name/am/amd-blis/build-date.patch
new file mode 100644
index 000000000000..7b0e11f4f0f3
--- /dev/null
+++ b/pkgs/by-name/am/amd-blis/build-date.patch
@@ -0,0 +1,13 @@
+diff --git a/configure b/configure
+index d96114619..119040151 100755
+--- a/configure
++++ b/configure
+@@ -1913,7 +1913,7 @@ set_default_version()
+ 	echo "${script_name}: determining default version string."
+
+ 	# Use what's in the version file as-is.
+-	version="AOCL-BLAS $(cat "${version_file}") Build $(date +%Y%m%d)"
++	version="AOCL-BLAS $(cat "${version_file}") Build $(date -d "@$SOURCE_DATE_EPOCH" +%Y%m%d)"
+ }
+
+
diff --git a/pkgs/by-name/am/amd-blis/package.nix b/pkgs/by-name/am/amd-blis/package.nix
index a6c7a2a2f4f7..0e59a24ed3f6 100644
--- a/pkgs/by-name/am/amd-blis/package.nix
+++ b/pkgs/by-name/am/amd-blis/package.nix
@@ -33,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hqb/Q1CBqtC4AXqHNd7voewGUD675hJ9IwvP3Mn9b+M=";
   };
 
+  patches = [
+    # Set the date stamp to $SOURCE_DATE_EPOCH
+    ./build-date.patch
+  ];
+
   inherit blas64;
 
   nativeBuildInputs = [
