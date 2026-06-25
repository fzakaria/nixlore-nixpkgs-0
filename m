From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlc: 3.9a -> 3.12, use requireFile
Date: Thu, 25 Jun 2026 18:38:06 +0000
Message-ID: <535356.patch.bd23c642670d@nixpkgs.nixlore.dev>
In-Reply-To: <535356@nixpkgs.nixlore.dev>
References: <535356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535356/commits/bd23c642670da92ed1c7aef717f044efa9fa376f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to download outside a browser yields an empty file, so automated
download is no longer possible, it seems. Older versions are not
available, so eventually this will fail.
---
 pkgs/by-name/ml/mlc/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ml/mlc/package.nix b/pkgs/by-name/ml/mlc/package.nix
index c6b8a3852dc2..fee5db378e74 100644
--- a/pkgs/by-name/ml/mlc/package.nix
+++ b/pkgs/by-name/ml/mlc/package.nix
@@ -1,16 +1,17 @@
 {
   lib,
   stdenv,
-  fetchurl,
   patchelf,
+  requireFile,
 }:
 stdenv.mkDerivation rec {
   pname = "mlc";
-  version = "3.9a";
+  version = "3.12";
 
-  src = fetchurl {
-    url = "https://downloadmirror.intel.com/736634/mlc_v${version}.tgz";
-    sha256 = "EDa5V56qCPQxgCu4eddYiWDrk7vkYS0jisnG004L+jQ=";
+  src = requireFile {
+    url = "https://www.intel.com/content/www/us/en/download/736633/intel-memory-latency-checker-intel-mlc.html";
+    sha256 = "4b8f7685d71998dd5d445432ab40c2115158462bfcd359113ae551a84e250c50";
+    name = "mlc_v${version}.tgz";
   };
 
   sourceRoot = "Linux";
