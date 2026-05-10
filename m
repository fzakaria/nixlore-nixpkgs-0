From: "IQubic" <IQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modrith-app: JRE Error: Could not check Java version
Date: Sun, 10 May 2026 22:00:04 +0000
Message-ID: <518866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518866
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

So, I'm trying to use `modrinth-app` to setup and manage my Minecraft versions and mods. The UI works flawlessly, and I have no issues navigating the menus. However, when I try to create a new instance Modrinth attempts to download Java 25 for me, and then fails with this message:
`An error occurred
JRE error: Could not check Java version at path /home/sophia/.local/share/ModrinthApp/meta/java_versions/zulu25.34.17-ca-jre25.0.3-linux_x64/bin/java`

I have such a Java binary at the location listed in the error message, but attempting to run that gives a standard NixOS error:
```
Could not start dynamically linked executable: ./.local/share/ModrinthApp/meta/java_versions/zulu25.34.17-ca-jre25.0.3-linux_x64/bin/java
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
Is there some way I can get NixOS to modify the Java binaries used by Modrinth so that it will work properly? I don't have any explicit Java configuration in my system configs, because I don't do any Java programming, and I'd expect any Java programs in `nixpkgs` to do the right thing for me.

### Steps to reproduce

1. Install and launch ModrinthApp
2. Click the plus on the left sidebar to make a new instance
3. Click "Custom Setup"
4. Select a loader (all of them fail in the same way)
5. Click "Create Instance"
6. Wait a few second while Modrinth tries and fails to setup Java.

### Expected behaviour

I was expecting the nixpkgs derivation take the necessary steps to do the Java + NixOS setup for me, in a way that would work with Modrinth.

### System metadata

``` 
- system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260507-dev_7831c98
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sophia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sophia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/sophia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sophia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sophia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gsyy520dxnpxky18xg2i4p49ayxhbvlq-lix-2.96.0-dev-pre20260507-dev_7831c98/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`
```

### Notify maintainers

@getchoo @Hythera @encode42 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/518866
