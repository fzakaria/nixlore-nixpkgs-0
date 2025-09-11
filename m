From: "nemonical" <nemonical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/freenet: cannot load Sone plugin
Date: Thu, 11 Sep 2025 15:34:26 +0000
Message-ID: <442067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442067
X-GitHub-Login: nemonical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Loading the Sone plugin from the freesite linked in the default bookmarks fails with the following error message:

```
The plugin USK@nwa8lHa271k2QvJ8aa0Ov7IHAV-DFOCFgmDt3X6BpCI,DuQSUZiI~agF8c-6tjsFFGuZ8eICrzWCILB60nT8KKo,AQACAAE/sone/82/sone-current.jar could not be loaded: class java.lang.NoSuchMethodError: 'void com.google.common.base.Preconditions.checkArgument(boolean, java.lang.String, java.lang.Object, java.lang.Object)'
       at com.google.inject.TypeLiteral.getSupertype(TypeLiteral.java:238)
       at com.google.inject.spi.InjectionPoint.hierarchyFor(InjectionPoint.java:868)
       at com.google.inject.spi.InjectionPoint.getInjectionPoints(InjectionPoint.java:656)
       at com.google.inject.spi.InjectionPoint.forInstanceMethodsAndFields(InjectionPoint.java:378)
       at com.google.inject.spi.InjectionPoint.forInstanceMethodsAndFields(InjectionPoint.java:397)
       at com.google.inject.internal.BindingBuilder.toProvider(BindingBuilder.java:118)
       at com.google.inject.internal.BindingBuilder.toProvider(BindingBuilder.java:42)
       at net.pterodactylus.sone.main.FreenetModule.configure(FreenetModule.kt:18)
       at com.google.inject.spi.Elements$RecordingBinder.install(Elements.java:344)
       at com.google.inject.spi.Elements.getElements(Elements.java:103)
       at com.google.inject.internal.InjectorShell$Builder.build(InjectorShell.java:137)
       at com.google.inject.internal.InternalInjectorCreator.build(InternalInjectorCreator.java:103)
       at com.google.inject.Guice.createInjector(Guice.java:87)
       at com.google.inject.Guice.createInjector(Guice.java:69)
       at com.google.inject.Guice.createInjector(Guice.java:59)
       at net.pterodactylus.sone.main.SonePlugin.createInjector(SonePlugin.java:247)
       at net.pterodactylus.sone.main.SonePlugin.createInjector(SonePlugin.java:242)
       at net.pterodactylus.sone.main.SonePlugin.runPlugin(SonePlugin.java:195)
       at freenet.pluginmanager.PluginHandler.startPlugin(PluginHandler.java:44)
       at freenet.pluginmanager.PluginManager.realStartPlugin(PluginManager.java:383)
       at freenet.pluginmanager.PluginManager.startPluginFreenet(PluginManager.java:367)
       at freenet.clients.http.PproxyToadlet$4.run(PproxyToadlet.java:176)
       at freenet.support.PooledExecutor$MyThread.innerRun(PooledExecutor.java:259)
       at freenet.support.PooledExecutor$MyThread.realRun(PooledExecutor.java:197)
       at freenet.support.io.NativeThread.run(NativeThread.java:156)
```

### Steps to reproduce

1. Start freenet
2. Go to bookmarked Sone site
3. Copy the key to the plugin
4. Load the plugin in the Plugin Manager

### Expected behaviour

Plugin loads successfully and a new tab in the navbar at the top of the web interface called "Sone" appears

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source`

### Notify maintainers


@nagy 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442067
