From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.schemathesis: init at 4.19.0
Date: Fri, 22 May 2026 09:14:03 +0000
Message-ID: <522967.patch.cecdfc629831@nixpkgs.nixlore.dev>
In-Reply-To: <522967@nixpkgs.nixlore.dev>
References: <522967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522967/commits/cecdfc62983115fc71190782075dcdfd4f9552be
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/schemathesis/default.nix   | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/schemathesis/default.nix

diff --git a/pkgs/development/python-modules/schemathesis/default.nix b/pkgs/development/python-modules/schemathesis/default.nix
new file mode 100644
index 000000000000..323ae320976c
--- /dev/null
+++ b/pkgs/development/python-modules/schemathesis/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  click,
+  harfile,
+  httpx,
+  hypothesis,
+  hypothesis-graphql,
+  hypothesis-jsonschema,
+  jsonschema-rs,
+  junit-xml,
+  pyrate-limiter,
+  pytest,
+  pyyaml,
+  requests,
+  rich,
+  starlette-testclient,
+  tenacity,
+  tomli,
+  typing-extensions,
+  werkzeug,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "schemathesis";
+  version = "4.19.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-FfNIFmMEOPR7Pi+KcfIYHBAjqkWNQUMX4B/OQAAdAGY=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    harfile
+    httpx
+    hypothesis
+    hypothesis-graphql
+    hypothesis-jsonschema
+    jsonschema-rs
+    junit-xml
+    pyrate-limiter
+    pytest
+    pyyaml
+    requests
+    rich
+    starlette-testclient
+    tenacity
+    typing-extensions
+    werkzeug
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+
+  # Test suite requires `hypothesis-openapi` (not packaged) plus a large
+  # network/property-based fixture set. Rely on the smoke check below.
+  doCheck = false;
+
+  pythonImportsCheck = [ "schemathesis" ];
+
+  meta = {
+    description = "Adaptive API testing for OpenAPI and GraphQL";
+    homepage = "https://github.com/schemathesis/schemathesis";
+    changelog = "https://github.com/schemathesis/schemathesis/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tembleking ];
+    mainProgram = "schemathesis";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73ea6e0ad256..a7e906e41aa2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17531,6 +17531,8 @@ self: super: with self; {
 
   schema-salad = callPackage ../development/python-modules/schema-salad { };
 
+  schemathesis = callPackage ../development/python-modules/schemathesis { };
+
   schemdraw = callPackage ../development/python-modules/schemdraw { };
 
   schiene = callPackage ../development/python-modules/schiene { };
