From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.22.0 -> 3.29.0
Date: Sun, 18 Oct 2026 16:22:42 +0000
Message-ID: <567449.rc4307767768@nixpkgs.nixlore.dev>
In-Reply-To: <567449.rc4116174967@nixpkgs.nixlore.dev>
References: <567449@nixpkgs.nixlore.dev> <567449.rc4116174967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567449#discussion_r4307767768
X-GitHub-Login: mdaniels5757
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

@xanderio does this patch not work for you? It works for me too...

---
## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · ded87f8cfc7cb9873bab59fec64413b120cbf777 → 6b37b9cce11d6879316d135c8f818e20c1df3965\*

Expand this for a reproducible command.
```sh
npb --base ded87f8cfc7cb9873bab59fec64413b120cbf777 --head 6b37b9cce11d6879316d135c8f818e20c1df3965 --patch /dev/stdin -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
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
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `mealie.tests.mealie`
- `mealie`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `mealie.tests.mealie`
- `mealie`

### `aarch64-darwin`

❔ → ❔ · 2 packages
- `mealie.tests.mealie`
- `mealie`
