From: "danielwe" <danielwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: visidata
Date: Fri, 04 Sep 2026 10:16:34 +0000
Message-ID: <559848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559848
X-GitHub-Login: danielwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On aarch64-darwin:
```sh
nix build "github:NixOS/nixpkgs/9387b3f#visidata"
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/344130547

### Relevant log output
```console
[...]
Traceback (most recent call last):
  File "/nix/store/l4ivr24ivhni6rxg87b3sdp5a33x26wb-visidata-3.4/bin/.vd-wrapped", line 9, in <module>
    sys.exit(vd_cli())
  File "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/lib/python3.14/pathlib/__init__.py", line 1011, in mkdir
    os.mkdir(self, mode)
FileNotFoundError: [Errno 2] No such file or directory: '/homeless-shelter/Library/Application Support/visidata'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/lib/python3.14/pathlib/__init__.py", line 1011, in mkdir
    os.mkdir(self, mode)
FileNotFoundError: [Errno 2] No such file or directory: '/homeless-shelter/Library/Application Support'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/lib/python3.14/pathlib/__init__.py", line 1011, in mkdir
    os.mkdir(self, mode)
FileNotFoundError: [Errno 2] No such file or directory: '/homeless-shelter/Library'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/var/nix/builds/nix-47938-1148383378/source/visidata/main.py", line 548, in vd_cli
    rc = main_vd()
  File "/nix/var/nix/builds/nix-47938-1148383378/source/visidata/main.py", line 510, in main_vd
    vd.reloadMacros()
  File "/nix/var/nix/builds/nix-47938-1148383378/source/visidata/macros.py", line 231, in reloadMacros
    vd.macros.reload()
  File "/nix/var/nix/builds/nix-47938-1148383378/source/visidata/stored_list.py", line 23, in reload
    p = self.path
  File "/nix/var/nix/builds/nix-47938-1148383378/source/visidata/stored_list.py", line 19, in path
    vdpath.mkdir(parents=True)
  File "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/lib/python3.14/pathlib/__init__.py", line 1015, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
  File "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/lib/python3.14/pathlib/__init__.py", line 1015, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
  File "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/lib/python3.14/pathlib/__init__.py", line 1015, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
  File "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/lib/python3.14/pathlib/__init__.py", line 1011, in mkdir
    os.mkdir(self, mode)
OSError: [Errno 30] Read-only file system: '/homeless-shelter'
[...]
```
### Additional context

The issue is that, on macOS and since version 3.4 (#557336), visidata's test suite writes to `$HOME/Library/Application Support/visidata`. This fails with the default, unwriteable `HOME=/homeless-shelter`.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/3jimg4nwv1acgkf0xjj55vxs004qfs0j-source`

### Notify maintainers

@7c6f434c
@markus1189

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559848
