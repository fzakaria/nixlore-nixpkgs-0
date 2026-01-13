From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alerta: 8.5.3 -> 9.0.4
Date: Tue, 13 Jan 2026 11:52:36 +0000
Message-ID: <479649.patch.db2d7b468245@nixpkgs.nixlore.dev>
In-Reply-To: <479649@nixpkgs.nixlore.dev>
References: <479649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479649/commits/db2d7b46824586f9e51bf42021c4ca0f3e67bf23
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/alerta/alerta/releases/tag/v9.0.4
---
 pkgs/by-name/al/alerta/package.nix | 66 +++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/al/alerta/package.nix b/pkgs/by-name/al/alerta/package.nix
index 5211f0bb37fe..a36418e2f014 100644
--- a/pkgs/by-name/al/alerta/package.nix
+++ b/pkgs/by-name/al/alerta/package.nix
@@ -1,36 +1,62 @@
 {
   lib,
+  fetchFromGitHub,
   python3,
-  fetchPypi,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "alerta";
-  version = "8.5.3";
-  format = "setuptools";
+  version = "9.0.4";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ePvT2icsgv+io5aDDUr1Zhfodm4wlqh/iqXtNkFhS10=";
+  src = fetchFromGitHub {
+    owner = "alerta";
+    repo = "alerta";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QK06Iosr4LXYA/WEQWuizLYElWfESPr7pgjkSXOmX4s=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
-    six
-    click
-    requests
-    requests-hawk
-    pytz
-    tabulate
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  doCheck = false;
+  dependencies =
+    with python3.pkgs;
+    [
+      bcrypt
+      blinker
+      cryptography
+      flask
+      flask-compress
+      flask-cors
+      mohawk
+      psycopg2
+      pyjwt
+      pymongo
+      pyparsing
+      python-dateutil
+      pytz
+      pyyaml
+      requests
+      requests-hawk
+      sentry-sdk
+      strenum
+      werkzeug
+    ]
+    ++ sentry-sdk.optional-dependencies.flask;
+
+  optional-dependencies = {
+    psycopg2 = with python3.pkgs; [ psycopg2 ];
+    pymongo = with python3.pkgs; [ pymongo ];
+  };
 
-  disabled = python3.pythonOlder "3.6";
+  # Tests require a mongodb instance
+  doCheck = false;
 
   meta = {
-    homepage = "https://alerta.io";
     description = "Alerta Monitoring System command-line interface";
-    mainProgram = "alerta";
+    homepage = "https://alerta.io";
+    changelog = "https://github.com/alerta/alerta/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "alerta";
   };
-}
+})
