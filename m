From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: weblate
Date: Tue, 22 Sep 2026 16:47:31 +0000
Message-ID: <565921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565921
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- On Nixpkgs 490d38243e4966639cb70b74b077bd9dcc740c2d, run "nix-build . -A weblate --check"

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/346536419#tabs-summary

### Relevant log output
```console
=================================== FAILURES ===================================
__________________________ FontModelTest.test_cleanup __________________________
[gw15] linux -- Python 3.14.7 /nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14

self = <weblate.fonts.tests.test_models.FontModelTest testMethod=test_cleanup>

    def test_cleanup(self) -> None:
        cleanup_font_files()
>       self.assert_font_files(0)

weblate/fonts/tests/test_models.py:32:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
weblate/fonts/tests/test_models.py:25: in assert_font_files
    for name in FONT_STORAGE.listdir(".")[1]:
                ^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <django.core.files.storage.filesystem.FileSystemStorage object at 0x7fffe8fe67b0>
path = '/build/source/data-test/xdist-kxczyp2_/fonts'

    def listdir(self, path):
        path = self.path(path)
        directories, files = [], []
>       with os.scandir(path) as entries:
             ^^^^^^^^^^^^^^^^
E       FileNotFoundError: [Errno 2] No such file or directory: '/build/source/data-test/xdist-kxczyp2_/fonts'

/nix/store/hgdz2jphhjz3miy1m1wshcmaqiy4csv2-python3.14-django-6.0.8/lib/python3.14/site-packages/django/core/files/storage/filesystem.py:187: FileNotFoundError
```
### Additional context

I consistantly fail to rebuild it. I suspect something related to the sandbox, but it seems correct, and it consistently fail. This happens both with "nix-build" and "nix build"

I will continue to investigate, but I see a recent package update, and suspect it might be related. https://github.com/NixOS/nixpkgs/pull/540351

I originally suspected the override from the NixOS module. I think it should be able to get rid of the override, and I will probably clean up and contribute that anyway once that root problem is solved.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260820.391b592`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/k3l29h5zgrq9bg5m483v4di1v88y7ygp-source`

### Notify maintainers

@erictapen
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves @erictapen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565921
