From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk3: Any gtk3 built program is glitchy
Date: Mon, 05 Jan 2026 00:28:41 +0000
Message-ID: <476995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476995
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

For any program built with gtk3, it experiences lots of weird artifacting and glitching.

### Steps to reproduce

1. Run any gtk3 app
2. Observe glitchy behaviour

### Expected behaviour

This should not happen

### Screenshots

https://github.com/user-attachments/assets/4896dbbf-0cfd-4393-a544-ba660705552d

This is Tym (built with gtk3). It's hard to get on video since it can be inconsistent but I did get some of the glitchyness. It's much worse in person, probably due to high refresh rate display.

### Relevant log output

```console
I don't see any obvious errors when looking at the stdout of problematic packages, unsure what to look for.
```

### Additional context

I noticed this issue when I upgraded my kernel from 6.18.0 to 6.18.1 but it has persisted until 6.18.3.

Looks very similar to https://github.com/NixOS/nixpkgs/issues/463220 but they claim it was fixed. Unsure if this has to do with Nvidia (currently 580.119.02).

I also experience this on PcmanFM, Lxappearance, and seemingly every other gtk3 app. However, gtk4 apps like Bottles, Helvum, and Pwvucontrol are fine.

This also may affect Electron programs like Discord, where text entry into textboxes can be delayed. Unsure if related or not.

I've tried downgrading Mesa all the way to 25.0.7 and upgrading to 25.3.3, but neither fixed it.

Running with different GSK_RENDERER options didn't change anything.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 25.11 (Xantusia), 25.11.20260103.30a3c51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/65lvd2sgh752p580mk6016wdkk3w828j-source`

### Notify maintainers

@7c6f434c I put you since you are the maintainer of the gtk3 package

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476995
