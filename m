From: "RigelNana" <RigelNana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wechat: incorrect hash
Date: Fri, 19 Dec 2025 14:53:50 +0000
Message-ID: <472412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472412
X-GitHub-Login: RigelNana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

On x86_64 NixOS unstable, wechat won't build.
```
error: hash mismatch in fixed-output derivation '/nix/store/5pyvndq7zp1rzbcvp7y2lswl5vnxnyh0-WeChatLinux_x86_64.AppImage.drv':
         specified: sha256-+r5Ebu40GVGG2m2lmCFQ/JkiDsN/u7XEtnLrB98602w=
            got:    sha256-d/zdb69gmIcgAFCbWLKGfmD8ZFfuDlYdOy7vUJ7SiXc=
```

### Steps to reproduce

```bash
NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#wechat
```


### Expected behaviour

successfully built

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

```
> nix-prefetch-url https://web.archive.org/web/20251106024907/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage
path is '/nix/store/8d4q3590sz0nvqzzv4yf42lzniihmzs6-WeChatLinux_x86_64.AppImage'
0xw9sag51vrf7cfmc3pfaxjgqq3yhsr5i6sh00h8g630mxpxvz3p
> nix hash convert --hash-algo sha256 --from nix32 0xw9sag51vrf7cfmc3pfaxjgqq3yhsr5i6sh00h8g630mxpxvz3p
sha256-d/zdb69gmIcgAFCbWLKGfmD8ZFfuDlYdOy7vUJ7SiXc=
```
is different from `sha256-+r5Ebu40GVGG2m2lmCFQ/JkiDsN/u7XEtnLrB98602w=`


### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251215.1306659`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/nv0f6mcdixfwhjqxnnrk3iwfvkgbrxjl-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472412
