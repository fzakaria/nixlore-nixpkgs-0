From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-to-sops: init at 2.0.0
Date: Tue, 12 Aug 2025 20:25:19 +0000
Message-ID: <433178.c3180915746@nixpkgs.nixlore.dev>
In-Reply-To: <433178@nixpkgs.nixlore.dev>
References: <433178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433178#issuecomment-3180915746
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs, I hope you'll find contributing to nixpkgs as useful as using it.

**suggestion**: use patch file over `postPatch` phase for multi-line patches

Instead of overriding `postPatch` you can use a patch file instead in `patches` if you wish to not go down this route then make sure you're using `--replace-fail` instead of `--replace` as the latter is deprecated.

**suggestion**: inform upstream about non-compliant setuptools

You should also submit an issue to upstream <https://github.com/tarasglek/github-to-sops> (PR is even better) about making setuptools compliant, ideally all downstream patches in nixpkgs should be submitted upstream so we can drop them in-tree.

**issue**: drop `with lib; ` pattern

- See https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2286540893
- See https://nix.dev/guides/best-practices#with-scopes

my reference diff for changes (use `git apply` to insert it in your working tree):
``` diff
diff --git a/pkgs/by-name/gi/github-to-sops/package.nix b/pkgs/by-name/gi/github-to-sops/package.nix
index d435b09dbf5e..df0e1afd0a9a 100644
--- a/pkgs/by-name/gi/github-to-sops/package.nix
+++ b/pkgs/by-name/gi/github-to-sops/package.nix
@@ -18,6 +18,10 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-HwJay5GaEWhXBsRijSgxX+FMKX7wIwssDVoekPKJ67M=";
   };

+  patches = [
+    ./use-compliant-license-schema.patch
+  ];
+
   build-system = with python3Packages; [
     setuptools
   ];
@@ -26,22 +30,13 @@ python3Packages.buildPythonApplication rec {
     sops
   ];

-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'license = {text = "MIT"}' 'license = "MIT"' \
-      --replace 'classifiers = [
-        "License :: OSI Approved :: MIT License"
-    ]' ""
-  '';
-
   passthru.updateScript = nix-update-script { };

-  meta = with lib; {
+  meta = {
     description = "Tool for managing infrastructure secrets in git repositories using SOPS and GitHub SSH keys";
     homepage = "https://github.com/tarasglek/github-to-sops";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "github-to-sops";
-    maintainers = with maintainers; [ typedrat ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ typedrat ];
   };
 }
diff --git a/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch b/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch
new file mode 100644
index 000000000000..5837d0e3fa37
--- /dev/null
+++ b/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch
@@ -0,0 +1,16 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 5f4c177..6a8f04a 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -5,10 +5,7 @@ description = "Standalone (no-dependencies beyond Python) script fetches SSH key
+ readme = "README.md"
+ requires-python = ">=3.8"
+ authors = [{name = "Taras Glek"}]
+-license = {text = "MIT"}
+-classifiers = [
+-    "License :: OSI Approved :: MIT License"
+-]
++license = "MIT"
+ dependencies = [
+
+ ]

```
