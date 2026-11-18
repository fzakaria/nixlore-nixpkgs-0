From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lancedb: 0.40.0 -> 0.41.0
Date: Wed, 18 Nov 2026 12:13:59 +0000
Message-ID: <589903.patch.e12672019032@nixpkgs.nixlore.dev>
In-Reply-To: <589903@nixpkgs.nixlore.dev>
References: <589903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589903/commits/e12672019032eef0798e42c508f4e4f1b1e3334d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/lancedb/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index 87b82b9309dd..1293943b179c 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -29,6 +29,7 @@
   # tests
   aiohttp,
   boto3,
+  cacert,
   datafusion,
   duckdb,
   pandas,
@@ -42,21 +43,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lancedb";
-  version = "0.40.0";
+  version = "0.41.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lancedb";
     repo = "lancedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6L6ayJJaL8nhO+ep9Us1zq+bYDaUashVjmzW1ji8yAk=";
+    hash = "sha256-abf4D6TSdeyxJyjengqus5zW/sef0/NfsvxrxDFjEVw=";
   };
 
   buildAndTestSubdir = "python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-aNTHrXC8Zheg5NG8Ew+jQNRcNLmZeVznzQqQgzRo9+s=";
+    hash = "sha256-znaeSv/jsHoJk8sqPZck8RmJs8La4KBUg05foG28O/I=";
   };
 
   # `lance-linalg`'s AVX-512 VNNI u8-distance kernels call `_mm512_dpbusd_epi32` /
@@ -123,6 +124,8 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aiohttp
     boto3
+    # reqwest panics with "No CA certificates were loaded from the system" otherwise
+    cacert
     datafusion
     duckdb
     pandas
