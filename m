From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: diffoscope: fails with KeyError when radare2 is in PATH
Date: Sat, 15 Aug 2026 19:55:40 +0000
Message-ID: <553088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553088
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

running diffoscope on ELF files when radare2 is in PATH results in `KeyError: 'offset'`

### Steps to reproduce

On stable:
`nix-shell --pure -p radare2 -p diffoscope -I nixpkgs=channel:nixos-26.05 --run 'diffoscope $(command -v bash) $(command -v find)'`
on unstable:
`nix-shell --pure -p radare2 -p diffoscope -I nixpkgs=channel:nixos-unstable --run 'diffoscope $(command -v bash) $(command -v find)'`

### Expected behaviour

No exception

### Screenshots

_No response_

### Relevant log output

```console
$  nix-shell --pure -p radare2 -p diffoscope -I nixpkgs=channel:nixos-26.05 --run 'diffoscope $(command -v bash) $(command -v find)'
Traceback (most recent call last):
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/main.py", line 780, in main
    sys.exit(run_diffoscope(parsed_args))
             ~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/main.py", line 720, in run_diffoscope
    difference = compare_root_paths(path1, path2)
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/comparators/utils/compare.py", line 75, in compare_root_paths
    difference = compare_files(file1, file2)
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/comparators/utils/compare.py", line 154, in compare_files
    return file1.compare(file2, source)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/comparators/utils/file.py", line 536, in compare
    difference = self._compare_using_details(other, source)
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/comparators/utils/file.py", line 471, in _compare_using_details
    details.extend(
    ~~~~~~~~~~~~~~^
        self.as_container.compare(
        ^^^^^^^^^^^^^^^^^^^^^^^^^^
            other.as_container, no_recurse=no_recurse
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        )
        ^
    )
    ^
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/comparators/utils/container.py", line 202, in compare_pair
    difference = compare_files(
        file1, file2, source=None, diff_content_only=no_recurse
    )
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/comparators/utils/compare.py", line 120, in compare_files
    has_same_content = file1.has_same_content_as(file2)
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/comparators/decompile.py", line 208, in has_same_content_as
    return self.hex_dump == other.hex_dump
           ^^^^^^^^^^^^^
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/comparators/decompile.py", line 258, in hex_dump
    self._hex_dump = self.decompiler.dump(self.offset, self.size)
                                          ^^^^^^^^^^^
  File "/nix/store/f3a3c4d3j6xzq73f25x09pwzgqw968iz-diffoscope-318/lib/python3.13/site-packages/diffoscope/comparators/decompile.py", line 245, in offset
    return self.data_dict["offset"]
           ~~~~~~~~~~~~~~^^^^^^^^^^
KeyError: 'offset'
```

### Additional context

removing radare2 from path (ie `-p radare2` from the command above) solves the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.05 (Yarara), 26.05.6693.6d65bfc1bcef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - channels(symphorien): `"home-manager-23.11.tar.gz"`
 - nixpkgs: `/nix/store/slnkcqkj6vp79m0i62rcc0k6zk2r8igz-nixos-26.05/nixo

### Notify maintainers

@danielfullmer 
@mdaniels5757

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553088
