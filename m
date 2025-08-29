From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghidra: Doesn't launch on aarch64-linux, "ghidra.GhidraRun" class was not found
Date: Fri, 29 Aug 2025 12:02:05 +0000
Message-ID: <438238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438238
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`ghidra` doesn't launch. Running it with log output shows that it can't find the `ghidra.GhidraRun` class to actually start up.

### Steps to reproduce

`nix-shell -p ghidra --run ghidra`

For log output: `<prefix>/lib/ghidra/support/launch.sh fg jdk Ghidra "" "" ghidra.GhidraRun ""`

### Expected behaviour

Ghidra opens up.

### Screenshots

_No response_

### Relevant log output
```console
↪ /nix/store/y8vh6579si7p2nknk1bxas9ci8kanyjn-ghidra-11.3.2/lib/ghidra/support/launch.sh fg jdk Ghidra "" "" ghidra.GhidraRun ""
openjdk version "21.0.7" 2025-04-15
OpenJDK Runtime Environment (build 21.0.7+6-nixos)
OpenJDK 64-Bit Server VM (build 21.0.7+6-nixos, mixed mode)
Exception in thread "main" java.lang.IllegalArgumentException: "ghidra.GhidraRun" class was not found
	at ghidra.GhidraLauncher.launch(GhidraLauncher.java:64)
	at ghidra.Ghidra.main(Ghidra.java:54)
```
### Additional context

`ghidra-bin` also fails to launch, but with a different error:
```
↪ /nix/store/x6kk2hrf1dx8snmyad5b59d8v8h3kbag-ghidra-11.3.2/lib/ghidra/support/launch.sh fg jdk Ghidra "" "" ghidra.GhidraRun ""
openjdk version "21.0.7" 2025-04-15
OpenJDK Runtime Environment (build 21.0.7+6-nixos)
OpenJDK 64-Bit Server VM (build 21.0.7+6-nixos, mixed mode)
Exception in thread "main" java.lang.NoClassDefFoundError: java/lang/invoke/LambdaForm$MH
	at java.base/java.lang.ClassLoader.defineClass0(Native Method)
	at java.base/java.lang.System$2.defineClass(System.java:2394)
	at java.base/java.lang.invoke.MethodHandles$Lookup$ClassDefiner.defineClass(MethodHandles.java:2505)
	at java.base/java.lang.invoke.InvokerBytecodeGenerator.loadMethod(InvokerBytecodeGenerator.java:249)
	at java.base/java.lang.invoke.InvokerBytecodeGenerator.generateCustomizedCode(InvokerBytecodeGenerator.java:712)
	at java.base/java.lang.invoke.LambdaForm.compileToBytecode(LambdaForm.java:849)
	at java.base/java.lang.invoke.LambdaForm.prepare(LambdaForm.java:807)
	at java.base/java.lang.invoke.MethodHandle.<init>(MethodHandle.java:482)
	at java.base/java.lang.invoke.BoundMethodHandle.<init>(BoundMethodHandle.java:52)
	at java.base/java.lang.invoke.BoundMethodHandle$Species_LL.<init>(java/lang/invoke/BoundMethodHandle$Species_LL)
	at java.base/java.lang.invoke.BoundMethodHandle$Species_LL.make(java/lang/invoke/BoundMethodHandle$Species_LL)
	at java.base/java.lang.invoke.BoundMethodHandle$Species_L.copyWithExtendL(BoundMethodHandle.java:236)
	at java.base/java.lang.invoke.MethodHandles.argumentsWithCombiner(MethodHandles.java:6266)
	at java.base/java.lang.invoke.MethodHandles.filterArgumentsWithCombiner(MethodHandles.java:6223)
	at java.base/java.lang.invoke.StringConcatFactory.filterInPrependers(StringConcatFactory.java:623)
	at java.base/java.lang.invoke.StringConcatFactory.generateMHInlineCopy(StringConcatFactory.java:549)
	at java.base/java.lang.invoke.StringConcatFactory.makeConcatWithConstants(StringConcatFactory.java:365)
	at java.base/java.lang.invoke.BootstrapMethodInvoker.invoke(BootstrapMethodInvoker.java:102)
	at java.base/java.lang.invoke.CallSite.makeSite(CallSite.java:316)
	at java.base/java.lang.invoke.MethodHandleNatives.linkCallSiteImpl(MethodHandleNatives.java:274)
	at java.base/java.lang.invoke.MethodHandleNatives.linkCallSite(MethodHandleNatives.java:264)
	at ghidra.GhidraLauncher.launch(GhidraLauncher.java:64)
	at ghidra.Ghidra.main(Ghidra.java:54)
```
Opened issue about this: #438240. Just wanted to mention this, to show that using the other package isn't an alternative right now.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11pre836203.dc9637876d0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: aarch64-linux
Additional system types: armv7l-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/etc/xdg/xdg-miriway/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/puna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/puna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fc2fahbbjjnpkp39isvi07vp7gywq9kn-lix-2.91.3/share`
 - channels(root): `"nix-index-database, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@roblabla @vringar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438238
