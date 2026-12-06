From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google-cloud-bigtable: migrate to finalAttrs
Date: Sun, 06 Dec 2026 22:30:54 +0000
Message-ID: <598490.patch.39bc4e222ea2@nixpkgs.nixlore.dev>
In-Reply-To: <598490@nixpkgs.nixlore.dev>
References: <598490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598490/commits/39bc4e222ea25da651d748c1dd64b1e551896b19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-bigtable/default.nix   | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-bigtable/default.nix b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
index 479d4a796888..100c8b3f8028 100644
--- a/pkgs/development/python-modules/google-cloud-bigtable/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
@@ -31,18 +31,18 @@
   nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-cloud-bigtable";
   version = "2.51.1";
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
-    tag = "google-cloud-bigtable-v${version}";
+    tag = "google-cloud-bigtable-v${finalAttrs.version}";
     hash = "sha256-a19pjYs296/fuCMtrm/cYjET7Z3nnmAj11BYiHQRe5U=";
   };
 
-  sourceRoot = "${src.name}/packages/google-cloud-bigtable";
+  sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-bigtable";
 
   pyproject = true;
 
@@ -129,8 +129,8 @@ buildPythonPackage rec {
   meta = {
     description = "Google Cloud Bigtable API client library";
     homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-bigtable";
-    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-bigtable-v${version}/packages/google-cloud-bigtable/CHANGELOG.md";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${finalAttrs.src.tag}/packages/google-cloud-bigtable/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.sarahec ];
   };
-}
+})
