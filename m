From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.flowsint-enrichers: init at 1.0.0
Date: Sun, 11 Jan 2026 21:54:58 +0000
Message-ID: <479162.patch.a7e06726f4ad@nixpkgs.nixlore.dev>
In-Reply-To: <479162@nixpkgs.nixlore.dev>
References: <479162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479162/commits/a7e06726f4ad007b8c798a66920d5412295d90c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enrichers for flowsint

https://github.com/reconurge/flowsint/blob/main/flowsint-enrichers
---
 .../flowsint-enrichers/default.nix            | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/flowsint-enrichers/default.nix

diff --git a/pkgs/development/python-modules/flowsint-enrichers/default.nix b/pkgs/development/python-modules/flowsint-enrichers/default.nix
new file mode 100644
index 000000000000..f292a4bc251c
--- /dev/null
+++ b/pkgs/development/python-modules/flowsint-enrichers/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildPythonPackage,
+  dnspython,
+  fetchFromGitHub,
+  flowsint,
+  hibpwned,
+  holehe,
+  httpx,
+  ignorant,
+  maigret,
+  phonenumbers,
+  poetry-core,
+  pydantic,
+  pydig,
+  python-whois,
+  reconcrawl,
+  reconspread,
+  recontrack,
+  requests-random-user-agent,
+  requests,
+  sherlock-project,
+  spacy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flowsint-enrichers";
+  pyproject = true;
+
+  inherit (flowsint) src version;
+
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+
+  pythonRelaxDeps = [
+    "alembic"
+    "bcrypt"
+    "cryptography"
+    "fastapi"
+    "jsonschema"
+    "neo4j"
+    "networkx"
+    "redis"
+    "sherlock-project"
+    "sse-starlette"
+    "uvicorn"
+  ];
+
+  pythonRemoveDeps = [
+    # Circular dependency
+    "flowsint-types"
+    "flowsint-core"
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    dnspython
+    hibpwned
+    holehe
+    httpx
+    ignorant
+    maigret
+    phonenumbers
+    pydantic
+    pydig
+    python-whois
+    reconcrawl
+    reconspread
+    recontrack
+    requests
+    requests-random-user-agent
+    sherlock-project
+    spacy
+  ];
+
+  # Circular dependency
+  doCheck = false;
+  # pythonImportsCheck = [ "flowsint_enrichers" ];
+
+  meta = {
+    description = "Enrichers for flowsint";
+    homepage = "https://github.com/reconurge/flowsint/blob/main/flowsint-enrichers";
+    changelog = "https://github.com/reconurge/flowsint/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 440f2411303d..2ddcab49afcc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5904,6 +5904,8 @@ self: super: with self; {
 
   flowsint-core = callPackage ../development/python-modules/flowsint-core { };
 
+  flowsint-enrichers = callPackage ../development/python-modules/flowsint-enrichers { };
+
   flowsint-types = callPackage ../development/python-modules/flowsint-types { };
 
   fluent-logger = callPackage ../development/python-modules/fluent-logger { };
