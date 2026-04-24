From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocq-mcp: init at 0.1.0
Date: Fri, 24 Apr 2026 03:11:32 +0000
Message-ID: <512974.patch.7a872572df7c@nixpkgs.nixlore.dev>
In-Reply-To: <512974@nixpkgs.nixlore.dev>
References: <512974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512974/commits/7a872572df7cdb09842be5ef0e6f7fa9d4c710ef
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocq-mcp/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ro/rocq-mcp/package.nix

diff --git a/pkgs/by-name/ro/rocq-mcp/package.nix b/pkgs/by-name/ro/rocq-mcp/package.nix
new file mode 100644
index 000000000000..0e82474d3fea
--- /dev/null
+++ b/pkgs/by-name/ro/rocq-mcp/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rocq-mcp";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LLM4Rocq";
+    repo = "rocq-mcp";
+    tag = finalAttrs.version;
+    hash = "sha256-EO7M6x/rboC41aYcyQbcJymqlYbIxir2P9Ib1CIO3kE=";
+  };
+
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"pytanque @ git+https://github.com/LLM4Rocq/pytanque.git"' '"pytanque"'
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    mcp
+    pytanque
+  ];
+
+  pythonImportsCheck = [ "rocq_mcp" ];
+
+  meta = {
+    description = "Model Context Protocol server for the Rocq/Coq proof assistant";
+    homepage = "https://github.com/LLM4Rocq/rocq-mcp";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ damhiya ];
+    mainProgram = "rocq-mcp";
+    platforms = lib.platforms.all;
+  };
+})
