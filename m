From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zbar
Date: Tue, 28 Oct 2025 13:53:48 +0000
Message-ID: <456461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456461
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build zbar on aarch64-darwin (or [x86_64-darwin which also fails on Hydra](https://hydra.nixos.org/build/310232765))

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310232763

### Relevant log output

```console
> ======================================================================
> FAIL: runTest (__main__.BuiltinTestCase.runTest)
> /private/tmp/nix-build-zbar-0.23.93.drv-0/source/examples/ean-13.png
> ----------------------------------------------------------------------
> Traceback (most recent call last):
>   File "/private/tmp/nix-build-zbar-0.23.93.drv-0/source/test/barcodetest.py", line 171, in runTest
>     actual = run_zbarimg((expect.get('href'),))
>   File "/private/tmp/nix-build-zbar-0.23.93.drv-0/source/test/barcodetest.py", line 139, in run_zbarimg
>     assert rc in (0, 4), \
>            ^^^^^^^^^^^^
> AssertionError: zbarimg returned error status (-11):
>
>
>
> ----------------------------------------------------------------------
> Ran 1 test in 37.493s
>
> FAILED (failures=1)
> make[3]: *** [Makefile:2531: check-images-py] Error 1
> make[3]: Leaving directory '/private/tmp/nix-build-zbar-0.23.93.drv-0/source'
> make[2]: *** [Makefile:2217: check-am] Error 2
> make[2]: Leaving directory '/private/tmp/nix-build-zbar-0.23.93.drv-0/source'
> make[1]: *** [Makefile:1911: check-recursive] Error 1
> make[1]: Leaving directory '/private/tmp/nix-build-zbar-0.23.93.drv-0/source'
> make: *** [Makefile:2219: check] Error 2
```

### Additional context

https://github.com/mchehab/zbar/blob/a549566ea11eb03622bd4458a1728ffe3f589163/test/barcodetest.py#L119C5-L140
It seems like the test cases call `zbarimg`, which is failing

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/81d6lv96pws78iijmmsra5ql8wxgb1cb-nixpkgs/nixpkgs`

### Notify maintainers

@7c6f434c 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456461
