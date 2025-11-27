From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.osc: crashes due to missing package
Date: Thu, 27 Nov 2025 16:15:06 +0000
Message-ID: <465662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465662
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Executing `osc` will lead to a crash, as a python package is missing.

### Steps to reproduce

1. Spawn a nix shell with `nix shell nixpkgspython3Packages.osc`
2. Execute `osc` when a config file exists

### Expected behaviour

OSC should parse the config files and be fully functional

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/bin/.osc-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/babysitter.py", line 256, in main
    sys.exit(run(commandline.OscMainCommand()))
             ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/babysitter.py", line 54, in run
    prg.main(argv)
    ~~~~~~~~^^^^^^
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/commandline.py", line 292, in main
    exit_code = cmd.run(args)
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/commandline_common.py", line 219, in run
    self.post_parse_args(args)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/commandline.py", line 155, in post_parse_args
    conf.get_config(
    ~~~~~~~~~~~~~~~^
        override_apiurl=args.apiurl,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...<10 lines>...
        store_dir=Path.cwd(),
        ^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/conf.py", line 2048, in get_config
    store = osc_store.get_store(store_dir)
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/store.py", line 33, in get_store
    store = git_scm.GitStore(path, check)
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/git_scm/store.py", line 532, in __init__
    super().__init__(path, check=check)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/git_scm/store.py", line 111, in __init__
    from ..gitea_api import Git
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/gitea_api/__init__.py", line 1, in <module>
    from .connection import Connection
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/gitea_api/connection.py", line 15, in <module>
    from .conf import Login
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/gitea_api/conf.py", line 9, in <module>
    from osc.util import yaml as osc_yaml
  File "/nix/store/921c9a65p9xpbhg58b5wrqs4xrf5ajnf-python3.13-osc-1.22.0/lib/python3.13/site-packages/osc/util/yaml.py", line 16, in <module>
    import ruamel.yaml
ModuleNotFoundError: No module named 'ruamel'
```
### Additional context

This issue is being opened solely for documentational purposes, a PR to fix this is on the way.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 26.05 (Yarara), 26.05.20251126.5c46f3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4g3kvbi43h3yizg07ydr6vy113vwhy7g-source`

### Notify maintainers

@peti @saschagrunert

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465662
