From: "ultra-azu" <ultra-azu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cosmic-applets: Battery Applet crashes at startup
Date: Sat, 26 Sep 2026 17:06:08 +0000
Message-ID: <567206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567206
X-GitHub-Login: ultra-azu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After logging in, the battery applet appears for a second or two and then crashes. If launched again (either manually or by re-adding it to the panel in COSMIC's settings), it will work fine again.


### Steps to reproduce

1. Log in.
2. Wait for desktop to appear. The battery icon should appear.
3. After about two seconds, the battery icon disappears.


### Expected behaviour

The battery applet should not crash.


### Screenshots

_No response_

### Relevant log output

```console
Sep 26 09:59:11 UltraFramework cosmic-panel[1783]: com.system76.CosmicAppletBattery: 
Sep 26 09:59:11 UltraFramework cosmic-panel[1783]: com.system76.CosmicAppletBattery: thread 'tokio-rt-worker' (2477) panicked at /build/cosmic-applets-1.2.0-vendor/source-git-10/cosmic-settings-daemon-subscription-1.0.7/src/lib.rs:69:55:
Sep 26 09:59:11 UltraFramework cosmic-panel[1783]: com.system76.CosmicAppletBattery: called `Option::unwrap()` on a `None` value
Sep 26 09:59:11 UltraFramework cosmic-panel[1783]: com.system76.CosmicAppletBattery: note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Sep 26 09:59:11 UltraFramework systemd-coredump[2982]: Process 2188 (cosmic-applet-b) of user 1000 terminated abnormally with signal 6/ABRT, processing...
```

### Additional context

This appears to be an almost, if not completely identical issue to this https://github.com/pop-os/cosmic-applets/issues/1421 . It appears there is a completed pull request made at upstream to fix this (https://github.com/pop-os/cosmic-applets/pull/1422).


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.05 (Yarara), 26.05.20260925.f5c082a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/q6zfrswar6d0fkihnxc198vmkdxrmvq5-source`

### Notify maintainers

@alyssais @nyabinary @HeitorAugustoLN @Pandapip1 @a-kenji @drakon64 @thefossguy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567206
