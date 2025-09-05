From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: archipelago: The Wind Waker Client can't find Dolphin Emulator
Date: Fri, 05 Sep 2025 00:45:58 +0000
Message-ID: <440284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440284
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The Wind Waker Client in Archipelago is unable to find Dolphin Emulator. I believe this is due to the fact that the AppImage is run under a `bwrap` environment. A workaround to this issue is to directly run the `ArchipelagoLauncher` from the extracted AppImage instead of running the `archipelago` derivation.

### Steps to reproduce

* Install the Flatpak version of Dolphin Emulator.
* Open The Legend of Zelda: The Wind Waker in Dolphin Emulator.
* Execute `nix run nixpkgs#archipelago` and then open The Wind Waker Client.
* Observe that the console repeatedly complains that `Connection to Dolphin failed, attempting again in 5 seconds...`.
* To test the workaround to the issue, execute the `ArchipelagoLauncher` from the extracted AppImage used by the `archipelago` derivation directly with `libGL` in `LD_LIBRARY_PATH`. For example:
```sh
LD_LIBRARY_PATH="/nix/store/dj26hb49f46nr46k4jbx6m4fkacw70zy-libglvnd-1.7.0/lib" /nix/store/p1150f4ibgr8pzqzf99q6426b60crjla-archipelago-0.6.3-extracted/opt/Archipelago/ArchipelagoLauncher
```
* Open The Wind Waker Client and observe that `Dolphin connected successfully.`

### Expected behaviour

I would expect that the nix package for `archipelago`'s The Wind Waker Client is able to connect to the Flatpak version of Dolphin Emulator.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`
```

### Notify maintainers

@pyrox0 @iqubic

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440284
