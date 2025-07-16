From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-python-libraries: script doesn't work when cwd is not update.nix's nixpkgs
Date: Wed, 16 Jul 2025 16:09:59 +0000
Message-ID: <425826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425826
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to update python packages with `update.nix` and the system `nixpkgs`:
```
nix-shell "<nixpkgs/maintainers/scripts/update.nix>" --argstr path python3Packages.optree --argstr skip-prompt true --argstr commit false
```
I get the following:
```
this derivation will be built:
  /nix/store/a9dnqpwg2llh8i5fkzzj4g0v666ifpzs-packages.json.drv
these 11 paths will be fetched (0.71 MiB download, 3.71 MiB unpacked):
  /nix/store/v2drnxjaw1vzzzciqf6m49r5zrv1md2a-acl-2.3.2-dev
  /nix/store/30j3mdzy1ghvki2a52lmsdvqx2b0zdav-attr-2.5.2-dev
  /nix/store/aml9dx7bfcwqgrb8qg5iyzzlxgmbjnsw-boehm-gc-8.2.8-dev
  /nix/store/9ixsr40mplakskn73wn5js8np0lvpkjr-libarchive-3.8.0
  /nix/store/8vk1592f5qpyf3n02yiykh000mshn74j-libarchive-3.8.0-dev
  /nix/store/8lfbfg3289aldpm7jnvlv2y37q827n6c-nix-2.28.4-dev
  /nix/store/hqzsrv5lwvgd2xj8b9lidv8ijzmbhvqr-nlohmann_json-3.11.3
  /nix/store/9svffjb4rli1f0j9idxr32wvhki17f9p-python3-3.13.4-env
  /nix/store/z36ai66b6gs8y19qd83rfwx9d2x0434m-python3.13-toolz-1.0.0
  /nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux
  /nix/store/w4lzapd3bf040qxcr5n47kki5khnhrr4-update-python-libraries
copying path '/nix/store/hqzsrv5lwvgd2xj8b9lidv8ijzmbhvqr-nlohmann_json-3.11.3' from 'https://cache.nixos.org'...
copying path '/nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/aml9dx7bfcwqgrb8qg5iyzzlxgmbjnsw-boehm-gc-8.2.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v2drnxjaw1vzzzciqf6m49r5zrv1md2a-acl-2.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/30j3mdzy1ghvki2a52lmsdvqx2b0zdav-attr-2.5.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9ixsr40mplakskn73wn5js8np0lvpkjr-libarchive-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z36ai66b6gs8y19qd83rfwx9d2x0434m-python3.13-toolz-1.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8vk1592f5qpyf3n02yiykh000mshn74j-libarchive-3.8.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9svffjb4rli1f0j9idxr32wvhki17f9p-python3-3.13.4-env' from 'https://cache.nixos.org'...
copying path '/nix/store/8lfbfg3289aldpm7jnvlv2y37q827n6c-nix-2.28.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w4lzapd3bf040qxcr5n47kki5khnhrr4-update-python-libraries' from 'https://cache.nixos.org'...
building '/nix/store/a9dnqpwg2llh8i5fkzzj4g0v666ifpzs-packages.json.drv'...
bash: /nix/store/bb9g6j2w3ymr1acnmsdd7zk7vb9ws4c4-comma-with-db-1.9.0/etc/profile.d/command-not-found.sh: No such file or directory

Going to be running update for following packages:
 - python3.13-optree-0.14.1


Running update for:
Enqueuing group of 1 packages
 - python3.13-optree-0.14.1: UPDATING ...
 - python3.13-optree-0.14.1: ERROR

--- SHOWING ERROR LOG FOR python3.13-optree-0.14.1 ----------------------

INFO:root:Updating packages...
warning: The old format conversion subcommands of `nix hash` were deprecated in favor of `nix hash convert`.
Traceback (most recent call last):
  File "/nix/store/w4lzapd3bf040qxcr5n47kki5khnhrr4-update-python-libraries", line 628, in <module>
    main()
    ~~~~^^
  File "/nix/store/w4lzapd3bf040qxcr5n47kki5khnhrr4-update-python-libraries", line 607, in main
    results = list(filter(bool, p.map(lambda pkg: _update(pkg, target), packages)))
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/_base.py", line 619, in result_iterator
    yield _result_or_cancel(fs.pop())
          ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/_base.py", line 317, in _result_or_cancel
    return fut.result(timeout)
           ~~~~~~~~~~^^^^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/_base.py", line 456, in result
    return self.__get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
    raise self._exception
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/thread.py", line 59, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/w4lzapd3bf040qxcr5n47kki5khnhrr4-update-python-libraries", line 607, in <lambda>
    results = list(filter(bool, p.map(lambda pkg: _update(pkg, target), packages)))
                                                  ~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/w4lzapd3bf040qxcr5n47kki5khnhrr4-update-python-libraries", line 549, in _update
    return _update_package(path, target)
  File "/nix/store/w4lzapd3bf040qxcr5n47kki5khnhrr4-update-python-libraries", line 512, in _update_package
    with open(path, "w") as f:
         ~~~~^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source/pkgs/development/python-modules/optree/default.nix'


--- SHOWING ERROR LOG FOR python3.13-optree-0.14.1 ----------------------
The update script for python3.13-optree-0.14.1 failed with exit code 1
```
This is because the update script hardcodes the path to the current file (which for system nixpkgs is in /nix/store) instead of using a relative path.

### Steps to reproduce
```
nix-shell "<nixpkgs/maintainers/scripts/update.nix>" --argstr path python3Packages.optree --argstr skip-prompt true --argstr commit false
```
### Expected behaviour

It should just work

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Other update scripts, such as nix-update, handle this correctly.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

### Notify maintainers

It appears to have none: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/up/update-python-libraries/package.nix

CC from `ci/OWNERS`: @mweinelt @natsukium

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425826
