From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gscan2pdf
Date: Sun, 10 May 2026 12:39:01 +0000
Message-ID: <518688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518688
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. Build `gscan2pdf`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/328109823

### Relevant log output

```console
error: Cannot build '/nix/store/jh1sk4g680h3ya75pgfnr4v89qnrq2sw-perl5.40.0-gscan2pdf-2.13.5.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/avn6p7kdfdamrc283j78zlj2xgk1x7lw-perl5.40.0-gscan2pdf-2.13.5-man
         /nix/store/m12l5bqxhflsygbxaxmc656qj766sq8q-perl5.40.0-gscan2pdf-2.13.5
       Last 25 log lines:
       > t/55_process_chain_w_delete2.t ................ 2026/05/10 12:36:12 No page with UUID D4236678-4C6C-11F1-B714-E91182181B32
       > 2026/05/10 12:36:12 Page for process D453D27C-4C6C-11F1-9334-E1DD3FA40486 no longer exists. Cannot unpaper.
       > t/55_process_chain_w_delete2.t ................ ok
       > t/6_PageRange.t ............................... ok
       > t/75_Bboxtree.t ............................... ok
       > t/7_Canvas.t .................................. 1/36 Gscan2pdf::Canvas::Bbox-Message: 12:36:14.166: deleted box brown at 214, 14
       > Gscan2pdf::Canvas::Bbox-Message: 12:36:14.184: deleted box quick at 92, 14
       > Gscan2pdf::Canvas::Bbox-Message: 12:36:14.184: deleted box The at 1, 14
       > Gscan2pdf::Canvas::Bbox-Message: 12:36:14.184: deleted box fox at 1, 80
       > Gscan2pdf::Canvas::Bbox-Message: 12:36:14.184: deleted box brown at 1, 159
       > t/7_Canvas.t .................................. ok
       > t/8_Config.t .................................. ok
       > t/90_MANIFEST.t ............................... skipped: Need the git repository to compare the MANIFEST.
       > t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
       > t/99_pod.t .................................... ok
       >
       > Test Summary Report
       > -------------------
       > t/113_save_pdf_with_downsample.t            (Wstat: 256 (exited 1) Tests: 1 Failed: 0)
       >   Non-zero exit status: 1
       >   Parse errors: Bad plan.  You planned 3 tests but ran 1.
       > Files=245, Tests=1177, 307 wallclock secs ( 0.71 usr  0.22 sys + 117.05 cusr 53.86 csys = 171.84 CPU)
       > Result: FAIL
       > Failed 1/245 test programs. 0/1177 subtests failed.
       > make: *** [Makefile:941: test_dynamic] Error 255
       For full logs, run:
         nix log /nix/store/jh1sk4g680h3ya75pgfnr4v89qnrq2sw-perl5.40.0-gscan2pdf-2.13.5.drv
error: Cannot build '/nix/store/xy4nrfa13bzprmjs9vl51a5xx9s66x0z-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qk2xfr0jzc92ivwf9pvnqv71nii03yxr-system-path
error: Cannot build '/nix/store/pr6c3csw566k5427234c2hw2b14ybf8s-nixos-system-z-pc-25.11.20260505.0c88e1f.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fw93f4khf11pfkjygvw6sdwhdixw7m8s-nixos-system-z-pc-25.11.20260505.0c88e1f
```

### Additional context

Ran nixos rebuild after flake update (I had not updated the version of nixpkgs stable) and build failed, no further changes to config were made. Seems like it's a test failure, as it has been in my previous gscan2pdf build error (#472749).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 25.11 (Xantusia), 25.11.20260501.26ef669`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/zg0fzjv0hmm0g6jdbqcf6b81b4hrqi5p-source`

### Notify maintainers

@pacien

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518688
