From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google-cloud-dns: migrate to finalAttrs
Date: Sat, 15 Aug 2026 21:08:24 +0000
Message-ID: <553119.patch.0a05dba28408@nixpkgs.nixlore.dev>
In-Reply-To: <553119@nixpkgs.nixlore.dev>
References: <553119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553119/commits/0a05dba2840846d618e4b2b9001c748b8d78f6ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-dns/default.nix        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-dns/default.nix b/pkgs/development/python-modules/google-cloud-dns/default.nix
index a65c63720493..93dffc6e1bcf 100644
--- a/pkgs/development/python-modules/google-cloud-dns/default.nix
+++ b/pkgs/development/python-modules/google-cloud-dns/default.nix
@@ -9,14 +9,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-cloud-dns";
   version = "0.37.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_dns";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-MJXO0NRtEGrEa1gvaPtzyVCHZvghttE0g54lwBspIaw=";
   };
 
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    # don#t shadow python imports
+    # don't shadow Python imports
     rm -r google
   '';
 
@@ -47,8 +47,8 @@ buildPythonPackage rec {
   meta = {
     description = "Google Cloud DNS API client library";
     homepage = "https://cloud.google.com/dns";
-    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-dns-v${version}/packages/google-cloud-dns/CHANGELOG.md";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-dns-v${finalAttrs.version}/packages/google-cloud-dns/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
