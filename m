From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] charles5: 5.0 -> 5.0.3
Date: Wed, 07 Jan 2026 04:50:30 +0000
Message-ID: <477629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477629
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add passthru.updateScript

Tested, works on x86_64-linux

Doesn't work on aarch64-darwin as same as 5.0, didn't fix, should I drop darwin support or package it from [dmg](https://www.charlesproxy.com/assets/release/5.0.3/charles-proxy-5.0.3.dmg)?
```
./result/bin/charles 
Did not find VAppearances using application class loader
INFO     com.charlesproxy.CharlesContext                       Java version: OpenJDK 64-Bit Server VM 17.0.16+8 (Eclipse Adoptium)
INFO     com.charlesproxy.CharlesContext                       Loading Configuration
INFO     com.charlesproxy.CharlesContext                       Version 5.0.3
INFO     com.charlesproxy.CharlesContext                       Loading Settings
INFO     com.charlesproxy.ConfigurationManager                 Loading: /Users/atri/.charles.config
INFO     com.charlesproxy.CharlesContext                       Loading Tools
WARNING  com.charlesproxy.gui.utils.UIUtils                    Look and feel was not found: org.violetlib.aqua.AquaLookAndFeel
java.lang.ClassNotFoundException: org.violetlib.aqua.AquaLookAndFeel
        at java.base/jdk.internal.loader.BuiltinClassLoader.loadClass(BuiltinClassLoader.java:641)
        at java.base/jdk.internal.loader.ClassLoaders$AppClassLoader.loadClass(ClassLoaders.java:188)
        at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:525)
        at java.base/java.lang.Class.forName0(Native Method)
        at java.base/java.lang.Class.forName(Class.java:467)
        at java.desktop/javax.swing.SwingUtilities.loadSystemClass(SwingUtilities.java:2036)
        at java.desktop/javax.swing.UIManager.setLookAndFeel(UIManager.java:637)
        at com.charlesproxy/com.charlesproxy.gui.utils.UIUtils.iScI(Unknown Source)
        at com.charlesproxy/com.charlesproxy.gui.utils.OkCb.iScI(Unknown Source)
        at com.charlesproxy/com.charlesproxy.gui.utils.UIUtils.iScI(Unknown Source)
        at com.charlesproxy/com.charlesproxy.main.kRuY.run(Unknown Source)
        at java.desktop/java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:308)
        at java.desktop/java.awt.EventQueue.dispatchEventImpl(EventQueue.java:773)
        at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:720)
        at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:714)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:399)
        at java.base/java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:86)
        at java.desktop/java.awt.EventQueue.dispatchEvent(EventQueue.java:742)
        at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101)
        at java.desktop/java.awt.EventDispatchThread.run(EventDispatchThread.java:90)
WARNING  com.charlesproxy.gui.utils.UIUtils                    Unsupported macOS look and feel: com.apple.laf.AquaLookAndFeel
INFO     com.charlesproxy.CharlesContext                       Configuring Access Control List
INFO     com.charlesproxy.CharlesContext                       Starting Proxy Server
INFO     com.charlesproxy.CharlesContext                       Starting Tools
INFO     com.charlesproxy.CharlesContext                       Configuring Proxies
WARNING  com.charlesproxy.CharlesContext                       Uncaught exception on main
java.lang.NoClassDefFoundError: Could not initialize class com.charlesproxy.macos.MacOSNative
        at com.charlesproxy/com.charlesproxy.macos.vQtF.kJKP(Unknown Source)
        at com.charlesproxy/com.charlesproxy.macos.vQtF.iScI(Unknown Source)
        at com.charlesproxy/com.charlesproxy.Vqpi.EHwQ(Unknown Source)
        at com.charlesproxy/com.charlesproxy.Vqpi.iScI(Unknown Source)
        at com.charlesproxy/com.charlesproxy.CharlesContext.start(Unknown Source)
        at com.charlesproxy/com.charlesproxy.Main.iScI(Unknown Source)
        at com.charlesproxy/com.charlesproxy.main.Main.main(Unknown Source)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:77)
        at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
        at java.base/java.lang.reflect.Method.invoke(Method.java:569)
        at com.charlesproxy/com.xk72.vGmK.kRuY.iScI(Unknown Source)
        at com.charlesproxy/com.charlesproxy.main.MainWithClassLoader.main(Unknown Source)
Caused by: java.lang.ExceptionInInitializerError: Exception java.lang.UnsatisfiedLinkError: no charles in java.library.path: /nix/store/7ic82lwvhl4sh8gq1564lc4514w2m7xg-charles-5.0.3/share/java [in thread "main"]
        at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2434)
        at java.base/java.lang.Runtime.loadLibrary0(Runtime.java:818)
        at java.base/java.lang.System.loadLibrary(System.java:2006)
        at com.charlesproxy/com.charlesproxy.macos.MacOSNative.<clinit>(Unknown Source)
        at com.charlesproxy/com.charlesproxy.macos.MkAr.kmft.<init>(Unknown Source)
        at java.base/jdk.internal.reflect.NativeConstructorAccessorImpl.newInstance0(Native Method)
        at java.base/jdk.internal.reflect.NativeConstructorAccessorImpl.newInstance(NativeConstructorAccessorImpl.java:77)
        at java.base/jdk.internal.reflect.DelegatingConstructorAccessorImpl.newInstance(DelegatingConstructorAccessorImpl.java:45)
        at java.base/java.lang.reflect.Constructor.newInstanceWithCaller(Constructor.java:500)
        at java.base/java.lang.reflect.Constructor.newInstance(Constructor.java:481)
        at com.charlesproxy/com.charlesproxy.macos.hsTx.EHwQ(Unknown Source)
        at com.charlesproxy/com.charlesproxy.macos.hsTx.iScI(Unknown Source)
        ... 11 more
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477629
base-commit: d15e523399770ccf44e942c1be90e67c844dce8b
