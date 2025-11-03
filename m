From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [25.05] mat2: fails to build
Date: Mon, 03 Nov 2025 17:31:25 +0000
Message-ID: <458168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458168
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`metadata-cleaner` fails to build. As of 11/2/25. It used to build find prior to this date.

When trying to build my config, placing `pkgs.metadata-cleaner` in my nix config file, I'm met with the following output:
```
============================= test session starts ==============================
platform linux -- Python 3.12.12, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
collected 125 items                                                            

tests/test_climat2.py .........................                          [ 20%]
tests/test_corrupted_files.py .......................................... [ 53%]
                                                                         [ 53%]
tests/test_deep_cleaning.py .....                                        [ 57%]
tests/test_libmat2.py ...................................F............   [ 96%]
tests/test_lightweight_cleaning.py ..                                    [ 97%]
tests/test_policy.py ...                                                 [100%]

=================================== FAILURES ===================================
____________________________ TestCleaning.test_html ____________________________

self = <tests.test_libmat2.TestCleaning testMethod=test_html>

    def test_html(self):
        shutil.copy('./tests/data/dirty.html', './tests/data/clean.html')
        p = web.HTMLParser('./tests/data/clean.html')
    
        meta = p.get_meta()
        self.assertEqual(meta['author'], 'jvoisin')
    
        ret = p.remove_all()
        self.assertTrue(ret)
    
        p = web.HTMLParser('./tests/data/clean.cleaned.html')
        self.assertEqual(p.get_meta(), {})
        self.assertTrue(p.remove_all())
    
        os.remove('./tests/data/clean.html')
        os.remove('./tests/data/clean.cleaned.html')
        os.remove('./tests/data/clean.cleaned.cleaned.html')
    
        with open('./tests/data/clean.html', 'w') as f:
            f.write('<title><title><pouet/><meta/></title></title><test/>')
>       p = web.HTMLParser('./tests/data/clean.html')

tests/test_libmat2.py:633: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
libmat2/web.py:57: in __init__
    self.__parser.feed(f.read())
/nix/store/jd20rkmqmkfkcvk2wl2lmzz7acq4svlr-python3-3.12.12/lib/python3.12/html/parser.py:142: in feed
    self.goahead(0)
/nix/store/jd20rkmqmkfkcvk2wl2lmzz7acq4svlr-python3-3.12.12/lib/python3.12/html/parser.py:224: in goahead
    k = self.parse_endtag(i)
/nix/store/jd20rkmqmkfkcvk2wl2lmzz7acq4svlr-python3-3.12.12/lib/python3.12/html/parser.py:481: in parse_endtag
    self.handle_endtag(tag)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <libmat2.web._HTMLParser object at 0x7ffff36b9df0>, tag = 'title'

    def handle_endtag(self, tag: str):
        if not self.__validation_queue:
>           raise ValueError("The closing tag %s doesn't have a corresponding "
                             "opening one in %s." % (tag, self.filename))
E           ValueError: The closing tag title doesn't have a corresponding opening one in ./tests/data/clean.html.

libmat2/web.py:133: ValueError
=============================== warnings summary ===============================
tests/test_corrupted_files.py: 8 warnings
tests/test_libmat2.py: 27 warnings
  /build/source/libmat2/archive.py:155: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zin.extract(member=item, path=temp_folder)

tests/test_corrupted_files.py: 7 warnings
tests/test_libmat2.py: 24 warnings
  /build/source/libmat2/archive.py:207: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zin.extract(member=item, path=temp_folder)

tests/test_libmat2.py::TestCleaningArchives::test_tar
  /build/source/tests/test_libmat2.py:734: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_tarbz2
  /build/source/tests/test_libmat2.py:804: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_targz
  /build/source/tests/test_libmat2.py:769: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_tarxz
  /build/source/tests/test_libmat2.py:839: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_libmat2.py::TestCleaning::test_html - ValueError: The closing tag title doesn't have a corresponding opening one ...
============ 1 failed, 124 passed, 70 warnings in 80.66s (0:01:20) =============
error: builder for '/nix/store/h5i1mxs75x83lc35y44srqyn0shx130f-python3.12-mat2-0.13.5.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/dyzblgkzd0pbhqwihgrijb0h5cc7nwal-metadata-cleaner-2.5.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mac527ibvvigpv4lzw7jf8q3lly2zah7-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sggx1nmbn1nn45g549m62kc2q0zlrhq9-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vx1872ghsf6xhqapvpsnx0590lxjypw9-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vpbissh93w6yq011lc5bdzv587wkkrc4-nixos-system-nixos-25.05.812242.3de8f8d73e35.drv' failed to build
```
### Steps to reproduce

1. Input `pkgs.metadata-cleaner` into your nixos config file
2. Run `sudo nixos-rebuild switch`

### Expected behaviour

metadata-cleaner will not build.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.05 (Warbler), 25.05.812242.3de8f8d73e35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/yzr20m248p468rli3qs426pvbjfm6mam-nixos-25.05/nixos`

### Notify maintainers

@dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458168
