From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serena: init at 0.1.4
Date: Fri, 03 Apr 2026 13:06:18 +0000
Message-ID: <506300.patch.9045e7289428@nixpkgs.nixlore.dev>
In-Reply-To: <506300@nixpkgs.nixlore.dev>
References: <506300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506300/commits/9045e72894287d6fcdf4f5aac4e93725f8114fbf
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serena/package.nix | 77 ++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/se/serena/package.nix

diff --git a/pkgs/by-name/se/serena/package.nix b/pkgs/by-name/se/serena/package.nix
new file mode 100644
index 000000000000..351044429374
--- /dev/null
+++ b/pkgs/by-name/se/serena/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  pyright,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "serena";
+  version = "0.1.4";
+  pyproject = true;
+
+  disabled = python3Packages.pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "oraios";
+    repo = "serena";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oj5iaQZa9gKjjaqq/DDT0j5UqVbPjWEztSuaOH24chI=";
+  };
+
+  postPatch = ''
+    # Remove the deprecated dotenv stub package (serena uses python-dotenv)
+    substituteInPlace pyproject.toml \
+      --replace-fail '"dotenv>=0.9.9",' ""
+
+    # Remove pyright from Python dependencies and make it available at runtime
+    # instead
+    substituteInPlace pyproject.toml \
+      --replace-fail '"pyright>=1.1.396,<2",' ""
+  '';
+
+  build-system = [ python3Packages.hatchling ];
+
+  pythonRelaxDeps = [
+    "mcp"
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ pyright ]}"
+  ];
+
+  dependencies = with python3Packages; [
+    anthropic
+    docstring-parser
+    flask
+    jinja2
+    joblib
+    mcp
+    overrides
+    pathspec
+    psutil
+    pydantic
+    python-dotenv
+    pyyaml
+    requests
+    ruamel-yaml
+    sensai-utils
+    tiktoken
+    tqdm
+    types-pyyaml
+  ];
+
+  optional-dependencies = with python3Packages; {
+    google = [ google-genai ];
+  };
+
+  pythonImportsCheck = [ "serena" ];
+
+  meta = {
+    description = "Coding agent toolkit providing semantic code operations for LLMs via MCP";
+    homepage = "https://github.com/oraios/serena";
+    changelog = "https://github.com/oraios/serena/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jpds ];
+  };
+})
