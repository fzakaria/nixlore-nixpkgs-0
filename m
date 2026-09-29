From: "Martijn Saelens" <martijn.saelens@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mkslides: init at 2.0.23
Date: Tue, 29 Sep 2026 21:05:19 +0000
Message-ID: <568383.patch.a415b6cd3392@nixpkgs.nixlore.dev>
In-Reply-To: <568383@nixpkgs.nixlore.dev>
References: <568383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568383/commits/a415b6cd3392de00c36572935223fd6daeebfcaf
X-GitHub-Login: MartenBE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added mkslides 2.0.23.
---
 pkgs/by-name/mk/mkslides/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/mk/mkslides/package.nix

diff --git a/pkgs/by-name/mk/mkslides/package.nix b/pkgs/by-name/mk/mkslides/package.nix
new file mode 100644
index 000000000000..9b989275c9c5
--- /dev/null
+++ b/pkgs/by-name/mk/mkslides/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mkslides";
+  version = "2.0.23";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MartenBE";
+    repo = "mkslides";
+    tag = finalAttrs.version;
+    hash = "sha256-pmlMZzOhTdgPf/D6NLLg3j/RZP4ldW3sOgafwZJtdtc=";
+    fetchSubmodules = true; # reveal.js and highlight.js are submodules.
+  };
+
+  build-system = [ python3Packages.uv-build ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    click
+    emoji
+    jinja2
+    jsonschema
+    livereload
+    markdown
+    natsort
+    omegaconf
+    python-frontmatter
+    pyyaml
+    rich
+    treelib
+    types-beautifulsoup4
+    types-markdown
+  ];
+
+  pythonImportsCheck = [ "mkslides" ];
+
+  meta = {
+    description = "Use mkslides to easily turn Markdown files into beautiful slides using the power of Reveal.js!";
+    mainProgram = "mkslides";
+    homepage = "https://github.com/MartenBE/mkslides";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.MartenBE
+    ];
+  };
+})
