From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.langgraph-cli: enable 'inmem' optional dependancy
Date: Wed, 06 Aug 2025 19:52:27 +0000
Message-ID: <431562.patch.19f0381dbc99@nixpkgs.nixlore.dev>
In-Reply-To: <431562@nixpkgs.nixlore.dev>
References: <431562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431562/commits/19f0381dbc99a1f395011b782c1bd4511db1144a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-cli/default.nix  | 22 ++++++++++---------
 .../langgraph-runtime-inmem/default.nix       | 14 +++++-------
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
index faaab1ce7e80..f395d6b61d2c 100644
--- a/pkgs/development/python-modules/langgraph-cli/default.nix
+++ b/pkgs/development/python-modules/langgraph-cli/default.nix
@@ -8,7 +8,10 @@
 
   # dependencies
   click,
+  langgraph,
+  langgraph-runtime-inmem,
   langgraph-sdk,
+  python-dotenv,
 
   # testing
   pytest-asyncio,
@@ -40,21 +43,20 @@ buildPythonPackage rec {
     langgraph-sdk
   ];
 
-  # Not yet. Depemnds on `langgraph-runtime-inmem` which isn't in github yet
-  # https://github.com/langchain-ai/langgraph/issues/5802
-  # optional-dependencies = {
-  #   "inmem" = [
-  #     langgraph-api
-  #     langgraph-runtime-inmem
-  #     python-dotenv
-  #   ]
-  # }
+  optional-dependencies = {
+    "inmem" = [
+      langgraph
+      langgraph-runtime-inmem
+      python-dotenv
+    ];
+  };
 
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
     docker-compose
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
diff --git a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
index 3dd52a5f6c7b..87d660138956 100644
--- a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
+++ b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
@@ -23,14 +23,6 @@ buildPythonPackage rec {
     hash = "sha256-chPmwJ+tUJoRK5xX9+r6mbYf95ZbX4Z3mP6Ra19nBxM=";
   };
 
-  # 1.5.24 (now 1.5.25) only affects non-cpython builds
-  # upgrade: https://github.com/NixOS/nixpkgs/pull/431547
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "blockbuster>=1.5.24,<2.0.0" \
-     "blockbuster>=1.5.23,<2.0.0"
-  '';
-
   build-system = [
     hatchling
   ];
@@ -44,6 +36,12 @@ buildPythonPackage rec {
     structlog
   ];
 
+  # Can remove after blockbuster version bump
+  # https://github.com/NixOS/nixpkgs/pull/431547
+  pythonRelaxDeps = [
+    "blockbuster"
+  ];
+
   pythonImportsCheck = [
     "langgraph_runtime_inmem"
   ];
