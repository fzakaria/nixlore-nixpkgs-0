From: "T3sT3ro" <T3sT3ro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_moon_1.41.8_=E2=86=92_2.2.2?=
Date: Tue, 21 Apr 2026 12:41:31 +0000
Message-ID: <512081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512081
X-GitHub-Login: T3sT3ro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

moon

### Upstream version

2.2.2

### Nixpkgs version

1.41.8

### Changelog

https://github.com/moonrepo/moon/releases/tag/v2.2.2

### Additional context

Stable branch uses moon 1.41.5 which seems to have issues with dependent tasks not running properly. 1.41.8 in unstable doesn't build with rust due to lifetime issues:
```
error: builder for '/nix/store/xhw19wchivnskbxa6r36r3i1ain0djhm-moon-1.41.8.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling http-auth v0.1.10
       >    Compiling shell-quote v0.7.2
       >    Compiling sdd v4.1.1
       >    Compiling glob v0.3.3
       >    Compiling human-sort v0.2.2
       >    Compiling saa v4.4.0
       >    Compiling starbase_shell v0.10.2
       >    Compiling docker_credential v1.3.2
       > error[E0310]: the parameter type `T` may not live long enough
       >    --> /build/moon-1.41.8-vendor/source-registry-0/sdd-4.1.1/src/ref_counted.rs:135:59
       >     |
       > 135 |         Collector::collect(Collector::current().as_ptr(), ptr as *mut dyn Collectible);
       >     |                                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     |                                                           |
       >     |                                                           the parameter type `T` must be valid for the static lifetime...
       >     |                                                           ...so that the type `T` will meet its required lifetime bounds
       >     |
       > help: consider adding an explicit lifetime bound
       >     |
       >  16 | impl<T: 'static> RefCounted<T> {
       >     |       +++++++++
       >
       > For more information about this error, try `rustc --explain E0310`.
       > error: could not compile `sdd` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix-store -l /nix/store/xhw19wchivnskbxa6r36r3i1ain0djhm-moon-1.41.8.drv
error: 1 dependencies of derivation '/nix/store/lvmdhqd98xf2mzf3z252wd7xcgxn0qh3-nix-shell-env.drv' failed to build
```
### Notify maintainers

@flemzord

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512081
