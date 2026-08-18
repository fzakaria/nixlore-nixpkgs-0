From: "Samuel Hopstock" <masrepus97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-mcp: Make available both as standalone application and python package
Date: Tue, 18 Aug 2026 13:40:24 +0000
Message-ID: <553924.patch.a7e8a016ca93@nixpkgs.nixlore.dev>
In-Reply-To: <553924@nixpkgs.nixlore.dev>
References: <553924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553924/commits/a7e8a016ca932c5165fb893d8c3567fb5b914ee9
X-GitHub-Login: Masrepus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/ha-mcp/package.nix            | 62 +----------------
 .../python-modules/ha-mcp/default.nix         | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 72 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/development/python-modules/ha-mcp/default.nix

diff --git a/pkgs/by-name/ha/ha-mcp/package.nix b/pkgs/by-name/ha/ha-mcp/package.nix
index 8a17ffb58426..4bae11b3b6f4 100644
--- a/pkgs/by-name/ha/ha-mcp/package.nix
+++ b/pkgs/by-name/ha/ha-mcp/package.nix
@@ -1,61 +1 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "ha-mcp";
-  version = "8.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "homeassistant-ai";
-    repo = "ha-mcp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-JjZyHfqSbo3T6uMd8JVvEDVpYIDpJQcd4fViNo5wrY8=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  pythonRelaxDeps = true;
-
-  dependencies =
-    with python3Packages;
-    [
-      cryptography
-      fastmcp
-      httpx
-      packaging
-      pydantic
-      pydantic-monty
-      python-dotenv
-      truststore
-      tzdata
-    ]
-    ++ httpx.optional-dependencies.socks;
-
-  # Tests require a running Home Assistant instance
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--use-github-releases"
-      "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
-    ];
-  };
-
-  pythonImportsCheck = [ "ha_mcp" ];
-
-  meta = {
-    description = "MCP server for controlling Home Assistant via natural language";
-    homepage = "https://github.com/homeassistant-ai/ha-mcp";
-    changelog = "https://github.com/homeassistant-ai/ha-mcp/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jamiemagee ];
-    mainProgram = "ha-mcp";
-  };
-})
+{ python3Packages }: with python3Packages; toPythonApplication ha-mcp
diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
new file mode 100644
index 000000000000..1faa153f3c31
--- /dev/null
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptography,
+  fastmcp,
+  httpx,
+  packaging,
+  pydantic,
+  pydantic-monty,
+  python-dotenv,
+  truststore,
+  tzdata,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ha-mcp";
+  version = "8.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "homeassistant-ai";
+    repo = "ha-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JjZyHfqSbo3T6uMd8JVvEDVpYIDpJQcd4fViNo5wrY8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = true;
+
+  dependencies = [
+    cryptography
+    fastmcp
+    httpx
+    packaging
+    pydantic
+    pydantic-monty
+    python-dotenv
+    truststore
+    tzdata
+  ]
+  ++ httpx.optional-dependencies.socks;
+
+  # Tests require a running Home Assistant instance
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
+    ];
+  };
+
+  pythonImportsCheck = [ "ha_mcp" ];
+
+  meta = {
+    description = "MCP server for controlling Home Assistant via natural language";
+    homepage = "https://github.com/homeassistant-ai/ha-mcp";
+    changelog = "https://github.com/homeassistant-ai/ha-mcp/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jamiemagee ];
+    mainProgram = "ha-mcp";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f64756574ea..38790af01f9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7390,6 +7390,8 @@ self: super: with self; {
 
   ha-iotawattpy = callPackage ../development/python-modules/ha-iotawattpy { };
 
+  ha-mcp = callPackage ../development/python-modules/ha-mcp { };
+
   ha-mqtt-discoverable = callPackage ../development/python-modules/ha-mqtt-discoverable { };
 
   ha-philipsjs = callPackage ../development/python-modules/ha-philipsjs { };
