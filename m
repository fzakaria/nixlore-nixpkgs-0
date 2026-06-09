From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-3.12.13-doc
Date: Tue, 09 Jun 2026 14:55:02 +0000
Message-ID: <499166.c4661037743@nixpkgs.nixlore.dev>
In-Reply-To: <499166@nixpkgs.nixlore.dev>
References: <499166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499166#issuecomment-4661037743
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few months ago I dug down into what was causing this, but I never saw this (GitHub) issue till now. If someone wants to untangle this mess and bring a fix over the finish line, by all means:
```diff
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 62a699d024..a7ef324312 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -837,7 +837,28 @@
         mv $out/share/doc/* $out/share/doc/python${pythonVersion}-${version}
       '';
 
-      nativeBuildInputs = with pkgsBuildBuild.python3.pkgs; [
+      nativeBuildInputs = let
+        silly = pkgsBuildBuild.python3.override {
+          self = silly;
+          packageOverrides = self: super: {
+            docutils = super.docutils.overrideAttrs (old: rec {
+              version = "0.21.2";
+              src = fetchurl {
+                url = "mirror://sourceforge/docutils/docutils-${version}.tar.gz";
+                hash = "sha256-OmsYcy7fGC2qPNEndbuzOM9WkUaPke7rEJ3v9uv6mG8=";
+              };
+            });
+            sphinx = super.sphinx.overrideAttrs (old: rec {
+              version = "8.2.3";
+              src = old.src.overrideAttrs { tag = "v${version}"; hash = "sha256-FoyCpDGDKNN2GMhE7gDpJLmWRWhbMCYlcVEaBTfXSEw="; };
+              postPatch = (old.postPatch or "") + ''
+                substituteInPlace pyproject.toml --replace-fail "roman-numerals-py" "roman-numerals"
+              '';
+              doCheck = false;
+            });
+          };
+        };
+        in with silly.pkgs; [
         sphinxHook
         python-docs-theme
       ];

```
