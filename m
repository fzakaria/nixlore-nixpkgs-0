From: "andreashgk" <andreashgk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ungoogled-chromium: 142.0.7444.59-1 fails to launch
Date: Wed, 05 Nov 2025 15:14:15 +0000
Message-ID: <458848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458848
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to launch chromium or ungoogled-chromium I never see the browser window. A short while later the process exits and prints an error to the terminal.

### Steps to reproduce

- Try to launch chromium on the latest nixos-unstable commit

### Expected behaviour

The program launches and shows a browser window.

### Screenshots

_No response_

### Relevant log output

```console
[10995:10995:0100/000000.914397:ERROR:media/gpu/vaapi/vaapi_wrapper.cc:1631] vaInitialize failed: unknown libva error
zsh: trace trap (core dumped)  chromium
[3:3:0100/000000.286028:ERROR:content/zygote/zygote_linux.cc:633] Zygote could not fork: process_type renderer numfds 5 child_pid -1
[3:3:0100/000000.286494:ERROR:content/zygote/zygote_linux.cc:665] write: Broken pipe (32)
```

### Additional context

This issue started occurring since updating to the latest nixos-unstable commit. It did not occur on the previous nixos-unstable commit I was running, which is about ~2 weeks old.
It seems to happen both with AMD graphics on my desktop and intel integrated graphics on my laptop. Both niri and gnome showed the same behaviour. I tried running version 142.0.7444.59-1 of the ungoogled-chromium appimage with appimage-run and it seemed to run without any issues. The `google-chrome` package also works.
Lastly, I tried running with kernel version 6.17.7 (non-cachyos) and the issue persisted. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.2`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`

### Notify maintainers

@networkException @emilylange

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458848
