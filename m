From: =?utf-8?q?Ga=C3=ABl_James?= <gael.james@aisin-europe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pydantic-ai-harness: init at 2.54.0
Date: Sun, 27 Sep 2026 22:39:44 +0000
Message-ID: <567683.patch.0a6a173a0a55@nixpkgs.nixlore.dev>
In-Reply-To: <567683@nixpkgs.nixlore.dev>
References: <567683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567683/commits/0a6a173a0a555643712b4bfdca6cd3fc82286df8
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pydantic-ai-harness/default.nix           | 62 +++++++++++++++++++
 .../pydantic-ai-slim/default.nix              |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-ai-harness/default.nix

diff --git a/pkgs/development/python-modules/pydantic-ai-harness/default.nix b/pkgs/development/python-modules/pydantic-ai-harness/default.nix
new file mode 100644
index 000000000000..97ebf7293bd7
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-ai-harness/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  genai-prices,
+  httpx,
+  json-repair,
+  pydantic-ai-slim,
+}:
+
+# Update together with pydantic-ai-slim
+# nixpkgs-update: no auto update
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydantic-ai-harness";
+  version = "2.54.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "pydantic-ai";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fkE2rww4xoJgeGCF/MP4ijZySTcU411NriIVa7w6NXs=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src/pydantic_ai_harness";
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    genai-prices
+    httpx
+    json-repair
+    pydantic-ai-slim
+  ];
+
+  # remove when #567678 is merged
+  pythonRelaxDeps = [
+    "json-repair"
+  ];
+
+  pythonImportsCheck = [ "pydantic_ai_harness" ];
+
+  meta = {
+    description = "The official capability library and harness for Pydantic AI";
+    homepage = "https://github.com/pydantic/pydantic-ai/tree/main/src/pydantic_ai_harness";
+    changelog = "https://github.com/pydantic/pydantic-ai/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gaelj ];
+  };
+})
diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
index 22c7344ddd42..0739dfa1cabe 100644
--- a/pkgs/development/python-modules/pydantic-ai-slim/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
@@ -65,6 +65,7 @@ buildPythonPackage (finalAttrs: {
     text = ''
       nix-update --build --commit python3Packages.genai-prices
       nix-update --build --commit python3Packages.pydantic-graph
+      nix-update --build --commit python3Packages.pydantic-ai-harness
       nix-update --build python3Packages.pydantic-ai-slim
     '';
   });
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 12945a0a3c89..89aac91de348 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14792,6 +14792,8 @@ self: super: with self; {
 
   pydantic = callPackage ../development/python-modules/pydantic { };
 
+  pydantic-ai-harness = callPackage ../development/python-modules/pydantic-ai-harness { };
+
   pydantic-ai-slim = callPackage ../development/python-modules/pydantic-ai-slim { };
 
   pydantic-argparse-extensible =
