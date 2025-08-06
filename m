From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.langgraph-runtime-inmem: init at 0.6.8
Date: Wed, 06 Aug 2025 19:52:26 +0000
Message-ID: <431562.patch.b9f7f0b65188@nixpkgs.nixlore.dev>
In-Reply-To: <431562@nixpkgs.nixlore.dev>
References: <431562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431562/commits/b9f7f0b6518898bec3d0abd5c2301973dc1e30dd
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langgraph-runtime-inmem/default.nix       | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/langgraph-runtime-inmem/default.nix

diff --git a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
new file mode 100644
index 000000000000..3dd52a5f6c7b
--- /dev/null
+++ b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  blockbuster,
+  langgraph,
+  langgraph-checkpoint,
+  sse-starlette,
+  starlette,
+  structlog,
+}:
+
+buildPythonPackage rec {
+  pname = "langgraph-runtime-inmem";
+  version = "0.6.8";
+  pyproject = true;
+
+  # Not available in any repository
+  src = fetchPypi {
+    pname = "langgraph_runtime_inmem";
+    inherit version;
+    hash = "sha256-chPmwJ+tUJoRK5xX9+r6mbYf95ZbX4Z3mP6Ra19nBxM=";
+  };
+
+  # 1.5.24 (now 1.5.25) only affects non-cpython builds
+  # upgrade: https://github.com/NixOS/nixpkgs/pull/431547
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "blockbuster>=1.5.24,<2.0.0" \
+     "blockbuster>=1.5.23,<2.0.0"
+  '';
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    blockbuster
+    langgraph
+    langgraph-checkpoint
+    sse-starlette
+    starlette
+    structlog
+  ];
+
+  pythonImportsCheck = [
+    "langgraph_runtime_inmem"
+  ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "Inmem implementation for the LangGraph API server";
+    homepage = "https://pypi.org/project/langgraph-runtime-inmem/";
+    # no changelog
+    license = lib.licenses.elastic20;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5566867bdfd2..52e4c751c1f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7890,6 +7890,8 @@ self: super: with self; {
 
   langgraph-prebuilt = callPackage ../development/python-modules/langgraph-prebuilt { };
 
+  langgraph-runtime-inmem = callPackage ../development/python-modules/langgraph-runtime-inmem { };
+
   langgraph-sdk = callPackage ../development/python-modules/langgraph-sdk { };
 
   langid = callPackage ../development/python-modules/langid { };
