From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice
Date: Sun, 01 Mar 2026 11:47:15 +0000
Message-ID: <495499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495499
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```nix
environment.systemPackages = with pkgs; [libreoffice]
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset
       Last 2 log lines:
       > cp: missing destination file operand after '/nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset/share/fonts/noto/'
       > Try 'cp --help' for more information.
       For full logs, run:
         nix log /nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv
error: Cannot build '/nix/store/3jfbc1vhp0z87gdbrf2lxsmzhmnm1wq8-fonts.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9i1i78kr2z14vv1lmr26fkcq4f9byp0q-fonts.conf
copying path '/nix/store/9vap1bzl0nv0kxn0ms62wbbrsrmm1761-adw-gtk3-6.4' from 'https://cache.nixos.org'
copying path '/nix/store/6rcij4a3pcjm94r0k0i3vil6qyhaamdy-mesa-26.0.1' from 'https://cache.nixos.org'
copying path '/nix/store/x0nqj95k7dbxw4d1vvsckqgl6lhmxhf1-gh-2.87.3' from 'https://cache.nixos.org'
copying path '/nix/store/4vw6fazzr31zc5198aynnk1ajv34y0a6-mpv-0.41.0-man' from 'https://cache.nixos.org'
copying path '/nix/store/qzpa1r0yqfjjxdim5iy36laymdjy5p2w-mpv-0.41.0-doc' from 'https://cache.nixos.org'
copying path '/nix/store/7bcamlsr1y22gsi3br0dvw0slw5k7qqz-mesa-26.0.1' from 'https://cache.nixos.org'
copying path '/nix/store/901b15n6qxgfmfphx0zyx3k708zg5x6f-helix-grammars' from 'https://cache.nixos.org'
copying path '/nix/store/q2ca1157v5641ll2ghq926yq83sqvfkl-mpv-0.41.0' from 'https://cache.nixos.org'
error: Cannot build '/nix/store/ngjcif1m2midmmqxb0ihyh9gplnzqakz-libreoffice-25.2.6.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k7mfwmfyf0qz59r1sm8cv1qv8k39piw4-libreoffice-25.2.6.2
error: Cannot build '/nix/store/9nan69dn2xfmqln7cdjd057frma4wncl-libreoffice-25.2.6.2-wrapped.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yw9sz5q0xc6d783q79ak6zp4gjvzw7dx-libreoffice-25.2.6.2-wrapped
copying path '/nix/store/1414cd3778d2mx2636cwb86w0k8cmasr-nvidia-vaapi-driver-0.0.16' from 'https://cache.nixos.org'
error: Cannot build '/nix/store/98f4wyrl90d0shggzqvkvsy6sp7m6yzx-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m23yhf97lly464bmgn74s72mc81961vs-system-path
copying path '/nix/store/8lyybn9v4qy7kcwi0fgqknn5xp2r2agc-onnxruntime-1.23.2' from 'https://cache.nixos.org'
error: Cannot build '/nix/store/vpcxkka7mgx45q59jyz2gn4s3hhcxz3w-nixos-system-homePC-26.05.20260227.dd9b079.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4ifzibf2a5rpgg6nx1prs3qmy5cb3rvm-nixos-system-homePC-26.05.20260227.dd9b079
```

### Additional context

Seems that the reason is noto-fonts-subset dependency

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@7c6f434c @Mathnerd314 @emilazy @jopejoe1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495499
