From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.dagster-graphql: init at 1.13.5
Date: Mon, 18 May 2026 14:45:58 +0000
Message-ID: <521607.patch.b694e2925002@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/b694e292500231e4c1efe910f00ba9ee6ee6f524
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GraphQL layer for interacting with a Dagster instance.
---
 .../dagster-graphql/default.nix               | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-graphql/default.nix

diff --git a/pkgs/development/python-modules/dagster-graphql/default.nix b/pkgs/development/python-modules/dagster-graphql/default.nix
new file mode 100644
index 000000000000..a578225088b1
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-graphql/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pythonOlder,
+
+  hatchling,
+
+  dagster,
+  gql,
+  graphene,
+  requests,
+  requests-toolbelt,
+  starlette,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-graphql";
+  version = "1.13.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "dagster-io";
+    repo = "dagster";
+    tag = finalAttrs.version;
+    hash = "sha256-I/yve9ztaaV9AXnWkocFplgrhxCm6KI7bd/W9TawQOM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python_modules/dagster-graphql";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    dagster
+    gql
+    graphene
+    requests
+    # Upstream depends on `gql[requests]`; pull in the `requests-toolbelt`
+    # transitive that the gql.transport.requests module imports at top level.
+    requests-toolbelt
+    starlette
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster_graphql" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "GraphQL layer for interacting with a Dagster instance";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+    mainProgram = "dagster-graphql";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4357e7d72b1a..abbd89e51bf7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3557,6 +3557,8 @@ self: super: with self; {
 
   dagster-dg-core = callPackage ../development/python-modules/dagster-dg-core { };
 
+  dagster-graphql = callPackage ../development/python-modules/dagster-graphql { };
+
   dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
 
   dagster-rest-resources = callPackage ../development/python-modules/dagster-rest-resources { };
