From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperpyyaml: mark broken for ruamel-yaml 0.19
Date: Thu, 26 Feb 2026 02:38:02 +0000
Message-ID: <493996.rc2856579741@nixpkgs.nixlore.dev>
In-Reply-To: <493996.rc2856023544@nixpkgs.nixlore.dev>
References: <493996@nixpkgs.nixlore.dev> <493996.rc2856023544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493996#discussion_r2856579741
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperpyyaml/default.nix b/pkgs/development/python-modules/hyperpyyaml/default.nix
> @@ -32,7 +33,14 @@ buildPythonPackage rec {
> [...]
> +    # requires ruamel.yaml>=0.17.28,<0.19.0 or tests fail
> +    (ruamel-yaml.overrideAttrs {
> +      src = fetchPypi {
> +        pname = "ruamel.yaml";
> +        version = "0.18.16";
> +        hash = "sha256-puWHUS88mYsiJdaKofNREcKfrRSu1WGibnP6tynsXlo=";
> +      };
> +    })

There's only a single test in the test suite, and it appears to be fundamentally incompatible:
```
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
collected 1 item

tests/test_hyperyaml.py F                                                [100%]

=================================== FAILURES ===================================
____________________________ test_load_hyperpyyaml _____________________________

tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_load_hyperpyyaml0')

    def test_load_hyperpyyaml(tmpdir):
        from hyperpyyaml import (
            load_hyperpyyaml,
            RefTag,
            Placeholder,
            dump_hyperpyyaml,
        )

        # Basic functionality
        yaml = """
        a: 1
        thing: !new:collections.Counter {}
        """
>       things = load_hyperpyyaml(yaml)
                 ^^^^^^^^^^^^^^^^^^^^^^

tests/test_hyperyaml.py:17:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
hyperpyyaml/core.py:189: in load_hyperpyyaml
    hparams = yaml.load(yaml_stream, Loader=loader)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/imindlm08wk8n5d0yhmm0ap3gcymqxdk-python3.13-pyyaml-6.0.3/lib/python3.13/site-packages/yaml/__init__.py:81: in load
    return loader.get_single_data()
           ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/aw6yr5gcas5hgzg0nm2gmykfihdkj3vv-python3.13-ruamel-yaml-0.19.1/lib/python3.13/site-packages/ruamel/yaml/constructor.py:117: in get_single_data
    node = self.composer.get_single_node()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/aw6yr5gcas5hgzg0nm2gmykfihdkj3vv-python3.13-ruamel-yaml-0.19.1/lib/python3.13/site-packages/ruamel/yaml/composer.py:77: in get_single_node
    document = self.compose_document()
               ^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/aw6yr5gcas5hgzg0nm2gmykfihdkj3vv-python3.13-ruamel-yaml-0.19.1/lib/python3.13/site-packages/ruamel/yaml/composer.py:100: in compose_document
    node = self.compose_node(None, None)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <ruamel.yaml.loader.Loader object at 0x7ffff6128ec0>, parent = None
index = None

    def compose_node(self, parent: Any, index: Any) -> Any:
        if self.parser.check_event(AliasEvent):
            event = self.parser.get_event()
            alias = event.anchor
            if alias not in self.anchors:
                raise ComposerError(
                    None, None, f'found undefined alias {alias!r}', event.start_mark,
                )
            return self.return_alias(self.anchors[alias])
        self.depth += 1
        event = self.parser.peek_event()
>       if self.loader.max_depth and self.depth > self.loader.max_depth:
           ^^^^^^^^^^^^^^^^^^^^^
E       AttributeError: 'Loader' object has no attribute 'max_depth'

/nix/store/aw6yr5gcas5hgzg0nm2gmykfihdkj3vv-python3.13-ruamel-yaml-0.19.1/lib/python3.13/site-packages/ruamel/yaml/composer.py:121: AttributeError
```
