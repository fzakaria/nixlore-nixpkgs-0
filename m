From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-3.12.13-doc
Date: Sun, 22 Mar 2026 20:09:49 +0000
Message-ID: <499166.c4106900639@nixpkgs.nixlore.dev>
In-Reply-To: <499166@nixpkgs.nixlore.dev>
References: <499166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499166#issuecomment-4106900639
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following would use python-docs-theme from python312Packages but it doesn't help:
```diff
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 62a699d02483..33c38f12fd4f 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -837,7 +837,7 @@ stdenv.mkDerivation (finalAttrs: {
         mv $out/share/doc/* $out/share/doc/python${pythonVersion}-${version}
       '';
 
-      nativeBuildInputs = with pkgsBuildBuild.python3.pkgs; [
+      nativeBuildInputs = with finalAttrs.finalPackage.pythonOnBuildForBuild.pkgs; [
         sphinxHook
         python-docs-theme
       ];
```
