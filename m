From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flask-swagger-ui: migrate to finalAttrs
Date: Fri, 23 Oct 2026 21:30:37 +0000
Message-ID: <578058.patch.51f28be038c5@nixpkgs.nixlore.dev>
In-Reply-To: <578058@nixpkgs.nixlore.dev>
References: <578058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578058/commits/51f28be038c54256dd3a0944d531a09c640fa33c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/flask-swagger-ui/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flask-swagger-ui/default.nix b/pkgs/development/python-modules/flask-swagger-ui/default.nix
index e4cfcbfa2ce4..249b3145a239 100644
--- a/pkgs/development/python-modules/flask-swagger-ui/default.nix
+++ b/pkgs/development/python-modules/flask-swagger-ui/default.nix
@@ -6,14 +6,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "flask-swagger-ui";
   version = "5.32.14";
   pyproject = true;
 
   src = fetchPypi {
     pname = "flask_swagger_ui";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-p3lUxjMu7Q+SaCt71+90n2MSf3NlqEqaimh+JvzEOg4=";
   };
 
@@ -31,4 +31,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ vanschelven ];
   };
-}
+})
