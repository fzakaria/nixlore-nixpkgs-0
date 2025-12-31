From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.google-cloud-logging: migrate to finalAttrs
Date: Wed, 31 Dec 2025 09:29:52 +0000
Message-ID: <475521.patch.68376b6ece1e@nixpkgs.nixlore.dev>
In-Reply-To: <475521@nixpkgs.nixlore.dev>
References: <475521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475521/commits/68376b6ece1eaff4924c2e4aa7fb0c435d16fb16
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-logging/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-logging/default.nix b/pkgs/development/python-modules/google-cloud-logging/default.nix
index 6dccc4cdb373..01a18a64c7e2 100644
--- a/pkgs/development/python-modules/google-cloud-logging/default.nix
+++ b/pkgs/development/python-modules/google-cloud-logging/default.nix
@@ -21,14 +21,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-cloud-logging";
   version = "3.13.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_logging";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-Oq4Fc7GhpPWezfRXH054gbWCO9Ep/kaVYcHEmn+opME=";
   };
 
@@ -85,8 +85,8 @@ buildPythonPackage rec {
   meta = {
     description = "Stackdriver Logging API client library";
     homepage = "https://github.com/googleapis/python-logging";
-    changelog = "https://github.com/googleapis/python-logging/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/googleapis/python-logging/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
