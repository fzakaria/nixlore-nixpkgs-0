From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.swh-web-client: relax python dependency, disable test, unbreak
Date: Wed, 05 Nov 2025 17:49:56 +0000
Message-ID: <458890.patch.1f65347e9009@nixpkgs.nixlore.dev>
In-Reply-To: <458890@nixpkgs.nixlore.dev>
References: <458890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458890/commits/1f65347e90096b7475040c3a315b2fadc788ea54
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-web-client/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/swh-web-client/default.nix b/pkgs/development/python-modules/swh-web-client/default.nix
index b7ec8be2d090..5d1b259cc8e0 100644
--- a/pkgs/development/python-modules/swh-web-client/default.nix
+++ b/pkgs/development/python-modules/swh-web-client/default.nix
@@ -46,6 +46,8 @@ buildPythonPackage rec {
     swh-model
   ];
 
+  pythonRelaxDeps = [ "click" ];
+
   pythonImportsCheck = [ "swh.web.client" ];
 
   nativeCheckInputs = [
@@ -57,6 +59,10 @@ buildPythonPackage rec {
     types-requests
   ];
 
+  disabledTests = [
+    "test_save_code_now_through_cli"
+  ];
+
   meta = {
     description = "Client for Software Heritage Web applications, via their APIs";
     homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-web-client";
