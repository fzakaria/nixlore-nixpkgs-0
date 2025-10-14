From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Tue, 14 Oct 2025 23:11:42 +0000
Message-ID: <450602.rc2430719120@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2421303699@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2421303699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2430719120
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -49,13 +49,15 @@ buildPythonPackage {
> [...]
>        version = "0.24.0";
>        src = fetchPypi {
>          inherit version;
>          inherit (tree-sitter) pname;
>          hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
>        };
> +      # No tests in the pypi source
> +      doCheck = false;

`TREE_SITTER_LANGUAGE_VERSION` comes from the tree-sitter submodule, so I guess we see this error when a dependency is targeting another tree-sitter version?

(Aside: how come `python3Packages.tree-sitter` is getting the normal `tree-sitter` by fetching git submodules, instead of dynamically linking against the nixpkgs package?)

I assume this is only relevant for tests, as the tests are testing against arbitrary grammars, while keymap-drawer only uses the tree-sitter-devicetree grammar.

> I made the keymap-drawer overrides a bit more robust, but I failed to fully fix the issue. Your review on my approach is welcome never the less. Perhaps you'd be able to find the issue now too.

Thanks for experimenting with this!

It's strange that even with your tree-sitter-python override, we still see test failures like:
```
    def test_properties(self):
        lang = Language(self.python)
>       self.assertEqual(lang.version, 14)
E       AssertionError: 15 != 14
```
...I assume that `self.python` here should be the overridden tree-sitter-python grammar?

TBH, I'm not keen on overriding grammar packages that are only used in the test suite, if they aren't also needed at runtime. I think this is just needlessly increasing the build closure. As keymap-drawer only uses tree-sitter-devicetree, maybe it's best to disable unrelated tests and/or patch tests that are using an arbitrary grammar to use tree-sitter-devicetree instead. That said, I'll take any solution that ends up working 😁 

To unblock this PR, I'm happy to go back to `doCheck = false` (or `doInstallCheck = false`) (or disabling only the `pytestCheckPhase`\*) for keymap-drawer's overridden tree-sitter. Then we can merge this PR and I can investigate re-enabling the tests separately.

In this case, the best way to disable pytest may be to override `nativeCheckInputs = []`, since currently it only contains `pytestCheckHook` and grammars used by the test suite.
