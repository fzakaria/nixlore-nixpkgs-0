From: "LucienDufour" <LucienDufour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.html2pdf4doc: 0.0.21 -> 0.0.25
Date: Fri, 19 Dec 2025 10:16:09 +0000
Message-ID: <471689.c3674450819@nixpkgs.nixlore.dev>
In-Reply-To: <471689@nixpkgs.nixlore.dev>
References: <471689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471689#issuecomment-3674450819
X-GitHub-Login: LucienDufour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to get the newest strictdoc to work, had to add three new dependencies: orjson pandas plotly

It requires a newer docutils, for which I opened a PR: https://github.com/NixOS/nixpkgs/pull/471917
However then sphinx 8.2.3 fails.

I quickly tried to get sphinx 8.2.3 to build, but it seems that just allowing the newer version and disabling the tests did not fully work, this was my try:
```
diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 36d8c62176e8..ab5b6d220e06 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -63,6 +63,8 @@ buildPythonPackage rec {
     hash = "sha256-FoyCpDGDKNN2GMhE7gDpJLmWRWhbMCYlcVEaBTfXSEw=";
   };
 
+  patchPhase = "sed -i 's/docutils>=0.20,<0.22/docutils>=0.20,<0.23/g' pyproject.toml";
+
   build-system = [ flit-core ];
 
   dependencies = [
@@ -137,6 +139,10 @@ buildPythonPackage rec {
     "test_load_mappings_cache"
     "test_load_mappings_cache_update"
     "test_load_mappings_cache_revert_update"
+    # AttributeError
+    "test_sphinx_directive_parse_text_to_nodes"
+    "test_sphinx_directive_parse_content_to_nodes"
+    "test_latex_labels"
   ]
   ++ lib.optionals (pythonAtLeast "3.12") [
     # https://github.com/sphinx-doc/sphinx/issues/12430

```
So now I gave up, hoping that someone takes over :)
