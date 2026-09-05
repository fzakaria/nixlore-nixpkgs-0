From: "Daniel Fahey" <dpf@helmcontrol.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.mcp-types: init at 2.1.1
Date: Sat, 05 Sep 2026 04:19:21 +0000
Message-ID: <560102.patch.c7cc359157b1@nixpkgs.nixlore.dev>
In-Reply-To: <560102@nixpkgs.nixlore.dev>
References: <560102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560102/commits/c7cc359157b14817a2dc7a44699ba6a1c116a4ec
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mcp-types/default.nix      | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcp-types/default.nix

diff --git a/pkgs/development/python-modules/mcp-types/default.nix b/pkgs/development/python-modules/mcp-types/default.nix
new file mode 100644
index 000000000000..50f48a7618c1
--- /dev/null
+++ b/pkgs/development/python-modules/mcp-types/default.nix
@@ -0,0 +1,54 @@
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
+  pydantic,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mcp-types";
+  version = "2.1.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "modelcontextprotocol";
+    repo = "python-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v3qS18hgOxLjm+IEa/knkfyh0Cz2QFtyqxXTZJepevU=";
+  };
+
+  # TODO: uncomment after bootstrap
+  # inherit (mcp) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/src/mcp-types";
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    pydantic
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "mcp_types" ];
+
+  meta = {
+    changelog = "https://github.com/modelcontextprotocol/python-sdk/releases/tag/${finalAttrs.src.tag}";
+    description = "Model Context Protocol wire types";
+    homepage = "https://github.com/modelcontextprotocol/python-sdk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      daniel-fahey
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c08adde847c4..1fed431f963b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10541,6 +10541,8 @@ self: super: with self; {
 
   mcp = callPackage ../development/python-modules/mcp { };
 
+  mcp-types = callPackage ../development/python-modules/mcp-types { };
+
   mcpadapt = callPackage ../development/python-modules/mcpadapt { };
 
   mcstatus = callPackage ../development/python-modules/mcstatus { };
