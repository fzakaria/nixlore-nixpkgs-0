From: "linusfri" <linusfri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gamma-launcher: AttributeError: 'NoneType' object has no attribute 'unpackinfo'
Date: Sun, 26 Jul 2026 13:02:58 +0000
Message-ID: <545945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545945
X-GitHub-Login: linusfri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When running ``gamma-launcher full-install --anomaly ./Anomaly --gamma ./GAMMA --cache-directory ./cache`` i get error ``AttributeError: 'NoneType' object has no attribute 'unpackinfo'``. The install/update then stops.

### Steps to reproduce

Run ``gamma-launcher full-install --anomaly ./Anomaly --gamma ./GAMMA --cache-directory ./cache`` when on nixpkgs release-26.05.

### Expected behaviour

The folders specified in install command gets created and populated with the necessary files for the game to work.

### Screenshots

https://github.com/user-attachments/assets/1e507a53-b0f8-4f8a-bfb3-36a9a0ff8c5b

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/bin/.gamma-launcher-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/cli.py", line 123, in main
    args.cobject().run(args)
    ~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/commands/install.py", line 333, in run
    self._install_mods()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/commands/install.py", line 271, in _install_mods
    mod.install(self._mod_dir)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/mods/installer/default.py", line 60, in install
    with DefaultTempDir(lambda x: self.extract(x), prefix="gamma-launcher-modinstall-") as pdir:
         ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/tempfile.py", line 62, in __enter__
    self._extract_func(s)
    ~~~~~~~~~~~~~~~~~~^^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/mods/installer/default.py", line 60, in <lambda>
    with DefaultTempDir(lambda x: self.extract(x), prefix="gamma-launcher-modinstall-") as pdir:
                                  ~~~~~~~~~~~~^^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/mods/installer/base.py", line 36, in extract
    self._dl.extract(to)
    ~~~~~~~~~~~~~~~~^^^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/mods/downloader/base.py", line 150, in extract
    extract_archive(self.archive, to)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/archive.py", line 84, in extract_archive
    _extract_func_dict.get(mime)(filename, path)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
  File "/nix/store/37v1hzcvyg6md8rspahy8dyj0928li6y-gamma-launcher-3.0/lib/python3.13/site-packages/launcher/archive.py", line 64, in _7zip_extractall
    _7zip_bcj2_workaround(f, p) if 'BCJ2*' in archive.archiveinfo().method_names else archive.extractall(p)
                                              ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/wr5ha09q9v3c8kq8f09ak7jar60415jm-python3.13-py7zr-1.1.3/lib/python3.13/site-packages/py7zr/py7zr.py", line 965, in archiveinfo
    self._get_method_names(),
    ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/wr5ha09q9v3c8kq8f09ak7jar60415jm-python3.13-py7zr-1.1.3/lib/python3.13/site-packages/py7zr/py7zr.py", line 823, in _get_method_names
    return get_methods_names([folder.coders for folder in self.header.main_streams.unpackinfo.folders])
                                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'unpackinfo'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.05 (Yarara), 26.05.20260724.597283a`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/8f0lb3wmc172l9zk9rpcwlz39hxzqdxp-source`

### Notify maintainers

@DrymarchonShaun @bbigras

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545945
