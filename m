From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzip: add passthru test
Date: Sun, 28 Dec 2025 15:10:07 +0000
Message-ID: <474819.patch.2c8543c3f311@nixpkgs.nixlore.dev>
In-Reply-To: <474819@nixpkgs.nixlore.dev>
References: <474819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474819/commits/2c8543c3f311750ea569fdf16bdc629718960ce6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/gzip/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index e424c911dfff..11c1ad453ec2 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -6,6 +6,10 @@
   updateAutotoolsGnuConfigScriptsHook,
   runtimeShellPackage,
   directoryListingUpdater,
+  # Tests
+  gzip,
+  less,
+  perl,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -45,6 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
     "ZLESS_PROG=zless"
   ];
 
+  nativeCheckInputs = [
+    less
+    perl
+  ];
+  doCheck = false;
+
   # Many gzip executables are shell scripts that depend upon other gzip
   # executables being in $PATH.  Rather than try to re-write all the
   # internal cross-references, just add $out/bin to PATH at the top of
@@ -62,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    tests.makecheck = gzip.overrideAttrs { doCheck = true; };
     updateScript = directoryListingUpdater {
       inherit (finalAttrs) pname version;
       url = "https://ftp.gnu.org/gnu/gzip/";
