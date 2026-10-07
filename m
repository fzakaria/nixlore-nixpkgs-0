From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.22.0 -> 3.29.0
Date: Wed, 07 Oct 2026 12:56:13 +0000
Message-ID: <567449.rc4207135206@nixpkgs.nixlore.dev>
In-Reply-To: <567449.rc4116174967@nixpkgs.nixlore.dev>
References: <567449@nixpkgs.nixlore.dev> <567449.rc4116174967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567449#discussion_r4207135206
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -162,10 +159,13 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
> [...]
> -     --replace-fail '"setuptools==83.0.0"' '"setuptools"'
> +     --replace-fail '"setuptools==84.0.0"' '"setuptools"'
>  
>      substituteInPlace mealie/__init__.py \
>        --replace-fail '__version__ = ' '__version__ = "v${version}" #'
> +
> +    # requires unpackaged `pydantic2ts` at import time
> +    rm tests/unit_tests/test_code_generation.py

Works on my machine ™️ 

```diff
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 93d51fd5ceab..a73d401d83af 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -163,9 +163,6 @@ pythonpkgs.buildPythonApplication (finalAttrs: {

     substituteInPlace mealie/__init__.py \
       --replace-fail '__version__ = ' '__version__ = "v${version}" #'
-
-    # requires unpackaged `pydantic2ts` at import time
-    rm tests/unit_tests/test_code_generation.py
   '';

   postInstall =
@@ -201,6 +198,11 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
     export NLTK_DATA=${nltk-data.averaged-perceptron-tagger-eng}
   '';

+  disabledTestPaths = [
+    # requires unpackaged `pydantic2ts`
+    "tests/unit_tests/test_code_generation.py"
+  ];
+
   passthru = {
     inherit frontend;
     updateScript = nix-update-script {
```
