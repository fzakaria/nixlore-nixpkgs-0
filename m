From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: expose `tree-sitter.json`
Date: Tue, 17 Feb 2026 02:49:35 +0000
Message-ID: <442281.rc2814739502@nixpkgs.nixlore.dev>
In-Reply-To: <442281.rc2783311030@nixpkgs.nixlore.dev>
References: <442281@nixpkgs.nixlore.dev> <442281.rc2783311030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442281#discussion_r2814739502
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
> @@ -17,6 +17,14 @@
>      meta = {
>        license = lib.licenses.mit;
>      };
> +    patches = [
> +      # See corresponding PR to upstream: <https://github.com/polarmutex/tree-sitter-beancount/pull/137>
> +      (fetchpatch {
> +        name = "fix: tree-sitter.json now obeys schema";
> +        url = "https://github.com/polarmutex/tree-sitter-beancount/commit/e470108e34435faecd447eedb502a89fad027336.diff";

As currently written, we need these patches, because of the `test_config` test I added:

```
$ nix-build -A python3.pkgs.tree-sitter-grammars.tree-sitter-beancount
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 5 validation errors for TreeS...
==================== 1 failed, 1 passed, 1 warning in 0.11s ====================
error: Cannot build '/nix/store/d7qdf2h1nqs4j37wbaaag1fgpdmilnid-python3.13-python-tree-sitter-beancount-2.5.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/q2f2n9s496x10c500gm9p03w8qkg1hbx-python3.13-python-tree-sitter-beancount-2.5.0-dist
         /nix/store/y3b5f35y95fn9g4wjkb4vsmjvya72pz0-python3.13-python-tree-sitter-beancount-2.5.0
       Last 25 log lines:
       > E         Field required [type=missing, input_value={'name': 'beancount', 'ur...nt', 'version': '2.4.1'}, input_type=dict]
       > E           For further information visit https://errors.pydantic.dev/2.12/v/missing
       > E       metadata.name
       > E         Extra inputs are not permitted [type=extra_forbidden, input_value='beancount', input_type=str]
       > E           For further information visit https://errors.pydantic.dev/2.12/v/extra_forbidden
       > E       metadata.url
       > E         Extra inputs are not permitted [type=extra_forbidden, input_value='https://github.com/polar...x/tree-sitter-beancount', input_type=str]
       > E           For further information visit https://errors.pydantic.dev/2.12/v/extra_forbidden
       > E       version
       > E         Extra inputs are not permitted [type=extra_forbidden, input_value='0.25.4', input_type=str]
       > E           For further information visit https://errors.pydantic.dev/2.12/v/extra_forbidden
       > E       generator
       > E         Extra inputs are not permitted [type=extra_forbidden, input_value={'abi': 15}, input_type=dict]
       > E           For further information visit https://errors.pydantic.dev/2.12/v/extra_forbidden
       >
       > /nix/store/y3b5f35y95fn9g4wjkb4vsmjvya72pz0-python3.13-python-tree-sitter-beancount-2.5.0/lib/python3.13/site-packages/tree_sitter_beancount/__init__.py:24: ValidationError
       > =============================== warnings summary ===============================
       > tests/test_language.py::test_language
       >   /build/python-tree-sitter-beancount-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
       >     lang = Language(language())
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 5 validation errors for TreeS...
       > ==================== 1 failed, 1 passed, 1 warning in 0.11s ====================
       For full logs, run:
         nix log /nix/store/d7qdf2h1nqs4j37wbaaag1fgpdmilnid-python3.13-python-tree-sitter-beancount-2.5.0.drv
```

We could remove this test, or disable it just for the problematic grammers, or leave the patches in. My inclination would be to leave the patches.
