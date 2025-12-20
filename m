From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gscan2pdf
Date: Sat, 20 Dec 2025 16:58:51 +0000
Message-ID: <472749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472749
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

https://hydra.nixos.org/search?query=perl5.40.0-gscan2pdf-2.13.5

### Relevant log output

```console
error: Cannot build '/nix/store/jw4lz6x8xg0sj4zf3d5dywzb6fymfv5r-perl5.40.0-gscan2pdf-2.13.5.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/5pblgikk0y2a32x0j5pr9vckdy48k73z-perl5.40.0-gscan2pdf-2.13.5-man
         /nix/store/v5vswl02r8lc9b799qwwaqk1117nqjxz-perl5.40.0-gscan2pdf-2.13.5
       Last 25 log lines:
       > t/55_process_chain_w_delete2.t ................ 2025/12/20 16:18:06 No page with UUID 77A48312-DDBF-11F0-A127-DE1CB7218BE5
       > 2025/12/20 16:18:06 Page for process 77C78DDA-DDBF-11F0-AD14-EF22852C8C63 no longer exists. Cannot unpaper.
       > t/55_process_chain_w_delete2.t ................ ok
       > t/6_PageRange.t ............................... ok
       > t/75_Bboxtree.t ............................... ok
       > t/7_Canvas.t .................................. 2/36 Gscan2pdf::Canvas::Bbox-Message: 16:18:08.021: deleted box brown at 214, 14
       > Gscan2pdf::Canvas::Bbox-Message: 16:18:08.038: deleted box quick at 92, 14
       > Gscan2pdf::Canvas::Bbox-Message: 16:18:08.038: deleted box The at 1, 14
       > Gscan2pdf::Canvas::Bbox-Message: 16:18:08.038: deleted box fox at 1, 80
       > Gscan2pdf::Canvas::Bbox-Message: 16:18:08.038: deleted box brown at 1, 159
       > t/7_Canvas.t .................................. ok
       > t/8_Config.t .................................. ok
       > t/90_MANIFEST.t ............................... skipped: Need the git repository to compare the MANIFEST.
       > t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
       > t/99_pod.t .................................... ok
       >
       > Test Summary Report
       > -------------------
       > t/04_Page.t                                 (Wstat: 256 (exited 1) Tests: 12 Failed: 1)
       >   Failed test:  7
       >   Non-zero exit status: 1
       > Files=246, Tests=1191, 260 wallclock secs ( 0.62 usr  0.19 sys + 101.46 cusr 53.50 csys = 155.77 CPU)
       > Result: FAIL
       > Failed 1/246 test programs. 1/1191 subtests failed.
       > make: *** [Makefile:941: test_dynamic] Error 255
       For full logs, run:
         nix log /nix/store/jw4lz6x8xg0sj4zf3d5dywzb6fymfv5r-perl5.40.0-gscan2pdf-2.13.5.drv
error: Cannot build '/nix/store/fxs01k0p4a7g5g10ykmcxgqpqs50nq0x-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jc0p2mgswh8pwvscr1m4fmsdz6m5g9q9-system-path
error: Cannot build '/nix/store/fr632js4xjrjcyvhzg9ng7pfszlc99ya-nixos-system-z-pc-25.11.20251215.c6f52eb.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ldsffyxjmvkip8n9vpg6hjgkw0zbmlpy-nixos-system-z-pc-25.11.20251215.c6f52eb
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/zax/nixos#nixosConfigurations."z-pc".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

I ran in to the similar issue #355168 upon a prior update, this issue is similar but seems slightly different. It has occurred immediately after updating my stable Nixpkgs to 25.11, I was on 25.05 before.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.05 (Warbler), 25.05.20251210.d2b1213`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/41119f50cmp7wrc02jmkm8mlh34p0cfx-source`

### Notify maintainers

@pacien 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472749
