From: "xiaot-evo" <xiaot-evo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wechat : WeChatLinux_x86_64.AppImage hash mismatch (fallback to web.archive.org)
Date: Thu, 01 Jan 2026 08:56:10 +0000
Message-ID: <475829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475829
X-GitHub-Login: xiaot-evo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `wechat` package fails to build due to a fixed-output derivation
hash mismatch.

The original upstream download URL for `WeChatLinux_x86_64.AppImage` appears to
be unavailable, causing the fetcher to fall back to `web.archive.org`.
The archived AppImage has different contents than the hash currently specified
in nixpkgs, which results in a build failure.

This issue breaks both NixOS and Home Manager configurations that include
`wechat`.

### Steps to reproduce

1. Use a nixpkgs revision that includes `wechat`.
2. Enable `wechat` in a NixOS or Home Manager configuration.
3. Run `nixos-rebuild switch` or `home-manager switch`.
4. Observe the build failure caused by a hash mismatch.

### Expected behaviour

`wechat` should build successfully without requiring users to manually update the SHA256 hash.

### Screenshots

https://github.com/user-attachments/assets/25d400f0-f6fb-4e26-af72-d4306a16f64e

### Relevant log output
```console
these 14 derivations will be built:
  /nix/store/dn3mwpjwjlbkyfwhaqlfvahlshvkcpah-WeChatLinux_x86_64.AppImage.drv
  /nix/store/0bmd9df75y0aa6hcm922d848g84knjrs-wechat-4.1.0.13-extracted.drv
  /nix/store/bgsnw692q07c9y392m4za40w9rsb57f4-wechat-4.1.0.13-init.drv
  /nix/store/m4nqn5lkv2a6l0b287fyi2qpvavim1w0-wechat-4.1.0.13-bwrap.drv
  /nix/store/8553x1chgp3ngl2klpvyqb8gdlmkysg0-wechat-4.1.0.13.drv
  /nix/store/gspb44c0c1zgyydz24shy8xfrssjs086-home-manager-path.drv
  /nix/store/0yda4yfnjkksw9pgppl6s3mi2jadyxzz-activation-script.drv
  /nix/store/darrjr27qw3fql3pp8sfwjbvqa788lx9-wechat-4.1.0.13-fish-completions.drv
  /nix/store/a6wr0p4bwy1a6fmzjzz2s8gc7ca0s3c1-xiaot_evo-fish-completions.drv
  /nix/store/b7njnxibvfjrbz74hz3ns155xm4p3g5w-man-paths.drv
  /nix/store/qiij5p51nzk6j3rn9pzpaz77hfa89s7n-man-cache.drv
  /nix/store/hzdzxs0f9j0525dd6ch6b9x3y3rncv83-hm_.manpath.drv
  /nix/store/lwmc1r1v76lfvs1hxampmicnbkjpzy4g-home-manager-files.drv
  /nix/store/bn5v3g1h54211sb9xhzk61pw0fha2b37-home-manager-generation.drv
WeChatLinux_x86_64.AppImage> building '/nix/store/dn3mwpjwjlbkyfwhaqlfvahlshvkcpah-WeChatLinux_x86_64.AppImage.drv'
WeChatLinux_x86_64.AppImage> structuredAttrs is enabled
WeChatLinux_x86_64.AppImage>
WeChatLinux_x86_64.AppImage> trying https://web.archive.org/web/20251219062558if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage
WeChatLinux_x86_64.AppImage>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
WeChatLinux_x86_64.AppImage>                                  Dload  Upload   Total   Spent    Left  Speed
WeChatLinux_x86_64.AppImage> 100 31317k 100 31317k   0     0  1036k     0   0:00:30  0:00:30 --:--:--  1961k
error: hash mismatch in fixed-output derivation '/nix/store/dn3mwpjwjlbkyfwhaqlfvahlshvkcpah-WeChatLinux_x86_64.AppImage.drv':
         specified: sha256-+r5Ebu40GVGG2m2lmCFQ/JkiDsN/u7XEtnLrB98602w=
            got:    sha256-kTAeaLPAbaemHy2ob4atiNoYiPq8TDMkSrTPBbVMkFQ=
error: Cannot build '/nix/store/0bmd9df75y0aa6hcm922d848g84knjrs-wechat-4.1.0.13-extracted.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3jz8gqjfn7hsm93ppdv64wlx7c4fgkyf-wechat-4.1.0.13-extracted
error: Cannot build '/nix/store/8553x1chgp3ngl2klpvyqb8gdlmkysg0-wechat-4.1.0.13.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9j8apfv09d8fqppgl02d77aj7bc11vp6-wechat-4.1.0.13
error: Cannot build '/nix/store/gspb44c0c1zgyydz24shy8xfrssjs086-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9ic9bgcckzkaza1srjp5drxlynck1ah5-home-manager-path
error: Cannot build '/nix/store/b7njnxibvfjrbz74hz3ns155xm4p3g5w-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fz1iy6pfpy9s1grxkcfzjkvj8zj263dh-man-paths
error: Cannot build '/nix/store/darrjr27qw3fql3pp8sfwjbvqa788lx9-wechat-4.1.0.13-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bskfaa709kkxsa59l57abi6v6gjgbgjh-wechat-4.1.0.13-fish-completions
error: Cannot build '/nix/store/bn5v3g1h54211sb9xhzk61pw0fha2b37-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/47f4d6r2rd2lvk9nczd008xd0wv65a9w-home-manager-generation
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/z06njwg9ih0wrfil85s2mynf2q6qwl75-nixpkgs/nixpkgs`

### Notify maintainers

@Prince213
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
GitHub: https://github.com/NixOS/nixpkgs/issues/475829
