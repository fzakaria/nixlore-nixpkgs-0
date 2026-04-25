From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: systemd stage 1 does not support Yubikeys yet
Date: Sat, 25 Apr 2026 10:31:08 +0000
Message-ID: <513332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513332
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

In my configuration I am currently using
```
  boot.loader = {
    systemd-boot.enable = true;
    timeout = 5;
    efi.canTouchEfiVariables = true;
  };
```
together with
```
  boot.initrd = {
    luks = {
      yubikeySupport = true; # Enable support for Yubikey PBA

      devices."cryptroot" = ...
```

I was about to update my system, but building the new config failed with an assertion error 
`systemd stage 1 does not support Yubikeys yet`

As far as I can tell, this assertion was added in https://github.com/NixOS/nixpkgs/commit/1bea49d3bf339a708dc8724a9f2ebd3047e212b5 and is now is triggered since https://github.com/NixOS/nixpkgs/pull/435781 was merged.

For now I am setting `  boot.initrd.systemd.enable = false;` which allows me to build my config, but my understanding is that this is discouraged and will be removed in a future NixOS release.

I am willing to migrate the Yubikey support to systemd stage one (or at least give it a try), but currently I don't know 
what the the fundamental changes with systemd as stage one are and what would be needed to get a(/my) Yubikey setup to work with it.
Perhaps someone can point me in the right direction

### Steps to reproduce

Try to use `boot.loader.systemd-boot.enable = true;` together with `boot.initrd.luks.yubikeySupport = true;`

### Expected behaviour

I would expect there to be a way to continue using yubikeys for luks encryption with the new systemd stage one.

### System metadata
For whatever reason this command is _reeeeallly_ slow; all I got so far is
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
```

### Notify maintainers

I don't want to blame anyone, I'm simply unsure who to ping here; feel free to ping whoever is more appropriate
@dasJ added the assertion (though that was 4 years ago)
@ElvishJerricco opened #435781 and @K900 merged it 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513332
