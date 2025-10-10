From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Fri, 10 Oct 2025 14:38:12 +0000
Message-ID: <450602.rc2420581264@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2420190014@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2420190014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2420581264
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
> @@ -1,26 +1,56 @@
> [...]
> +  preCheck = ''
> +    # https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-1721265871
> +    rm -r tree_sitter
> +  '';
> +
> +  disabledTests = [
> +    # test fails in nix sandbox
> +    "test_dot_graphs"

> I assume this is for the sandbox on Darwin, as on Linux it builds fine without disabling this test (even when it was disabled the first time). If you can, please check if Darwin requires disabling this and either remove it or make it Darwin specific.

I encountered this test failing on x86_64-linux, with:
```
=================================== FAILURES ===================================
__________________________ TestParser.test_dot_graphs __________________________

self = <tests.test_parser.TestParser testMethod=test_dot_graphs>

    def test_dot_graphs(self):
        from tempfile import TemporaryFile
    
        new_parse = ["graph {\n", 'label="new_parse"\n', "}\n"]
        parser = Parser(self.python)
        with TemporaryFile("w+") as f:
            parser.print_dot_graphs(f)
            parser.parse(b"foo")
            f.seek(0)
            lines = [f.readline(), f.readline(), f.readline()]
>           self.assertListEqual(lines, new_parse)
E           AssertionError: Lists differ: ['', '', ''] != ['graph {\n', 'label="new_parse"\n', '}\n']
E           
E           First differing element 0:
E           ''
E           'graph {\n'
E           
E           - ['', '', '']
E           + ['graph {\n', 'label="new_parse"\n', '}\n']

tests/test_parser.py:500: AssertionError
=========================== short test summary info ============================
FAILED tests/test_parser.py::TestParser::test_dot_graphs - AssertionError: Lists differ: ['', '', ''] != ['graph {\n', 'label="new_par...
========================= 1 failed, 58 passed in 0.14s =========================
```
