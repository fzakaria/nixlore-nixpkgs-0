From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.pydantic.doc: build offline documentation
Date: Fri, 03 Oct 2025 15:36:54 +0000
Message-ID: <448269.patch.e18f10b09253@nixpkgs.nixlore.dev>
In-Reply-To: <448269@nixpkgs.nixlore.dev>
References: <448269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448269/commits/e18f10b09253618ce4bf10c5dd9e705d7fadea97
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since documentation is built in a separate derivation to avoid infinite
recursion, this is no-rebuild change.
---
 .../python-modules/pydantic/default.nix       | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index a34ffbb95b29..7e641d828e53 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -1,10 +1,30 @@
 {
+  stdenv,
   lib,
   python,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
 
+  # documentation
+  autoflake,
+  beautifulsoup4,
+  build,
+  mike,
+  mkdocs,
+  mkdocs-exclude,
+  mkdocs-material,
+  mkdocs-redirects,
+  mkdocstrings,
+  mkdocstrings-python,
+  pydantic-docs,
+  pydantic-extra-types,
+  pydantic-settings,
+  pyupgrade,
+  ruff,
+  tomli,
+  pydantic,
+
   # build-system
   hatchling,
   hatch-fancy-pypi-readme,
@@ -84,6 +104,72 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pydantic" ];
 
+  passthru = {
+    # Can't build the documentation as output of the main derivation, since
+    # "mkdocstrings-python" indirectly depends on pydantic, causing infinite
+    # recursion.
+    #
+    # Adjust "name" output derivation to replicate look-and-feel of "doc" output,
+    # though.
+    doc = stdenv.mkDerivation {
+      inherit (pydantic) src version;
+      name = "${pydantic.name}-doc";
+
+      nativeBuildInputs = [
+        autoflake
+        beautifulsoup4
+        build
+        mike
+        mkdocs
+        mkdocs-exclude
+        mkdocs-material
+        mkdocs-material.optional-dependencies.imaging
+        mkdocs-redirects
+        mkdocstrings
+        mkdocstrings-python
+        pydantic
+        pydantic-docs
+        pydantic-core
+        pydantic-extra-types
+        pydantic-settings
+        python
+        pyupgrade
+        ruff
+        tomli
+      ];
+
+      #  * Patch-out LLM plugin for mkdocs which is not packaged in nixpkgs.
+      #  * Patch-out social plugin that tries to download fonts from goodle.
+      #  * Patch upstream build system to get "pydantic-settings" documentation
+      #    from the source of another package, and not from github.
+      patchPhase = ''
+        awk '/^-/         { skip = 0 }
+             /^- social/  { skip = 1 }
+             /^- llmstxt/ { skip = 1 }
+                          { if (!skip) print; }
+        ' mkdocs.yml > mkdocs.yml~
+        mv mkdocs.yml~ mkdocs.yml
+        cat << EOF >> docs/plugins/main.py
+        def render_pydantic_settings(markdown: str, page: Page) -> str | None:
+            if page.file.src_uri != 'concepts/pydantic_settings.md':
+                return None
+            with open("${pydantic-settings.src}/docs/index.md") as fp:
+                return re.sub(r'{{ *pydantic_settings *}}', fp.read(), markdown)
+        EOF
+      '';
+
+      buildPhase = ''
+        mkdocs build --no-strict
+      '';
+
+      # Follow the "sphinxHook" conventions.
+      installPhase = ''
+        mkdir -p $out/share/doc
+        cp -r ./site $out/share/doc/${pydantic.name}
+      '';
+    };
+  };
+
   meta = {
     description = "Data validation and settings management using Python type hinting";
     homepage = "https://github.com/pydantic/pydantic";
