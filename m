From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.google-cloud-run: migrate to finalAttrs
Date: Wed, 21 Jan 2026 17:23:10 +0000
Message-ID: <482357.patch.1d63baf402c9@nixpkgs.nixlore.dev>
In-Reply-To: <482357@nixpkgs.nixlore.dev>
References: <482357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482357/commits/1d63baf402c9d3e0d250189ef3f76d5d720d0e2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-run/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-run/default.nix b/pkgs/development/python-modules/google-cloud-run/default.nix
index 59d07bd26416..94e152fbdc93 100644
--- a/pkgs/development/python-modules/google-cloud-run/default.nix
+++ b/pkgs/development/python-modules/google-cloud-run/default.nix
@@ -11,14 +11,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-cloud-run";
   version = "0.15.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_run";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-FY8mRkP5gr+k9PGPnijFbqAOqVwki8inRuFZtTivq1c=";
   };
 
@@ -41,8 +41,8 @@ buildPythonPackage rec {
   meta = {
     description = "Google Cloud Run API client library";
     homepage = "https://pypi.org/project/google-cloud-run/";
-    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-run-v${version}/packages/google-cloud-run/CHANGELOG.md";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-run-v${finalAttrs.version}/packages/google-cloud-run/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
