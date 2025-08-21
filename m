From: "Underknowledge" <Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: widevine-cdm: x86 Google CDN returns 404
Date: Thu, 21 Aug 2025 21:27:50 +0000
Message-ID: <435671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435671
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The current Widevine CDM download URL used in `pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix` (e.g. `https://dl.google.com/widevine-cdm/4.10.2891.0-linux-x64.zip`) is not working anymore.

I tried brute-forcing other patch versions (e.g. 4.10.2900.x) but none of them are available at Google’s CDN.

The URL `https://dl.google.com/widevine-cdm/current.txt` shows version 1.4.9.1088, while the expected version in Nix is usually 4.10.x.x.

Context:
https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix#L9


### Steps to reproduce

Overwrite via ` (pkgs.chromium.override { enableWideVine = true; }); `  

or 

```nix
  nixpkgs.config = {
    chromium = {
      enableWideVine = true;
    };
  };
``` 

### Expected behaviour

no 404 on Download

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/q8jzrdmahvag50l1cgd4ahb6q75a3307-source.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://dl.google.com/widevine-cdm/4.10.2891.0-linux-x64.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/q8jzrdmahvag50l1cgd4ahb6q75a3307-source.drv
error: 1 dependencies of derivation '/nix/store/x88cvx7bi1dis5i9prq7bzxx0bx4y0j8-widevine-cdm-4.10.2891.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xca3lxbzns0rvxk5d2zd330p1f18mzn9-chromium-unwrapped-139.0.7258.127-wv.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d60kvmxs6l6if9mz3jf7wkhjpininy9m-chromium-139.0.7258.127.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n7ld1pk4l6an687dbgmisz4mg1j3n054-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q0pzisg599p9vzm698chpsl320b3myhf-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5by1dc68xqrslinhx1rz5rj88aif219v-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8j7z4mrs55iz82cg5qxxp43kizgpswh2-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fydqyp1qaylb1k6a6ia7pqkmch5114m5-nixos-system-W-T14s-25.11.20250819.2007595.drv' failed to build
```

### Additional context

I found `https://alien.slackbook.org/slackbuilds/chromium-widevine-plugin/build/4.10.2891.0-linux-x64.zip"` maybe we can re-use it? 
there is also https://dl.google.com/widevine-cdm/current.txt - but the versions differs from the expected output ( 4.10.2891.0 vs 1.4.9.1088) 
Arch uses the same URL as nixpkgs > https://aur.archlinux.org/packages/chromium-widevine


### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source
``` 

### Notify maintainers


@jlamur 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/435671
