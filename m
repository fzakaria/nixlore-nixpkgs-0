From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.genai-prices: init at 0.0.55
Date: Wed, 18 Mar 2026 20:33:13 +0000
Message-ID: <501138.patch.17b0635ee936@nixpkgs.nixlore.dev>
In-Reply-To: <501138@nixpkgs.nixlore.dev>
References: <501138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501138/commits/17b0635ee936d03b41d5fe5759845e1c8d402f06
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/genai-prices/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/genai-prices/default.nix

diff --git a/pkgs/development/python-modules/genai-prices/default.nix b/pkgs/development/python-modules/genai-prices/default.nix
new file mode 100644
index 000000000000..777e35e4edf9
--- /dev/null
+++ b/pkgs/development/python-modules/genai-prices/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  httpx,
+  pydantic,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "genai-prices";
+  version = "0.0.55";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "genai-prices";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FxHBVroKC9tgYJ+a429cnv7UVWMBoeTX+BEah7eD9Us=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/python";
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    httpx
+    pydantic
+  ];
+
+  pythonImportsCheck = [
+    "genai_prices"
+  ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Calculate prices for calling LLM inference APIs";
+    homepage = "https://github.com/pydantic/genai-prices";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 426268b1a572..50226bd2c521 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6088,6 +6088,8 @@ self: super: with self; {
     }
   );
 
+  genai-prices = callPackage ../development/python-modules/genai-prices { };
+
   genanki = callPackage ../development/python-modules/genanki { };
 
   general-sam = callPackage ../development/python-modules/general-sam { };
