From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: processing: 3D sketch can no longer run on x86_64-linux
Date: Sat, 21 Mar 2026 13:44:37 +0000
Message-ID: <501949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501949
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Processing sketch that used to build with processing 4.3.2 (the latest version in the stable channel) can no longer be launched using processing 4.4.10 (the one in the unstable channel) due to dependency error. The issue appears at first glance only on 3D sketch.

### Steps to reproduce

1. Install processing 4.4.10 from the unstable channel
2. create a folder named `code` and create a file named `code.pde` inside it.
3. in the parent directory which contains the `code/` folder run:
    ```bash
    processing cli --sketch=code --run
    ```
> [!note]
> To my knowledge, any 3D processing code will fail. If you need a code sample just put something like:
> ```processing
> float x,y,z;
>
> void setup() {
>   size(200,200,P3D);
>   x = width/2;
>   y = height/2;
>   z = 0;
> }
>
> void draw() {
>   translate(x,y,z);
>   rectMode(CENTER);
>   rect(0,0,100,100);
>
>   z++; // The rectangle moves forward as z increments.
> }
> ```
> c.f. [processing P3D guide](https://processing.org/tutorials/p3d)

### Expected behaviour

A new window should open and display the result of the code inside `code/code.pde` (in the snippet I gave, it should be white rectangle getting bigger).

### Screenshots

_No response_

### Relevant log output
```console
❯ processing cli --sketch=code --run
pure virtual method called
terminate called without an active exception
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=gasp
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=gasp
Warning: Caught Exception while retrieving executable temp base directory:
java.io.IOException: Could not determine a temporary executable directory
	at com.jogamp.common.util.IOUtil.getTempDir(IOUtil.java:1362)
	at com.jogamp.common.util.cache.TempFileCache.<clinit>(TempFileCache.java:84)
	at com.jogamp.common.util.cache.TempJarCache.initSingleton(TempJarCache.java:96)
	at com.jogamp.common.os.Platform$1.run(Platform.java:313)
	at com.jogamp.common.util.SecurityUtil.doPrivileged(SecurityUtil.java:80)
	at com.jogamp.common.os.Platform.<clinit>(Platform.java:290)
	at com.jogamp.nativewindow.NativeWindowFactory$1.run(NativeWindowFactory.java:226)
	at com.jogamp.common.util.SecurityUtil.doPrivileged(SecurityUtil.java:80)
	at com.jogamp.nativewindow.NativeWindowFactory.<clinit>(NativeWindowFactory.java:223)
	at com.jogamp.newt.NewtFactory$1.run(NewtFactory.java:69)
	at com.jogamp.common.util.SecurityUtil.doPrivileged(SecurityUtil.java:80)
	at com.jogamp.newt.NewtFactory.<clinit>(NewtFactory.java:66)
	at processing.opengl.PSurfaceJOGL.initIcons(PSurfaceJOGL.java:492)
	at processing.opengl.PSurfaceJOGL.initFrame(PSurfaceJOGL.java:146)
	at processing.core.PApplet.initSurface(PApplet.java:10234)
	at processing.core.PApplet.runSketch(PApplet.java:10140)
	at processing.core.PApplet.main(PApplet.java:9861)
java.lang.UnsatisfiedLinkError: Couldn't load library 'gluegen_rt' generically including [/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib, /nix/store/l67y20fliij2ix91nllprmrzrybq6xn2-pipewire-1.4.9-jack/lib, /nix/store/mc8zvbwmqjm3rbwgvc9y6ilw5bsdgsdx-processing-4.4.10/lib/app], nor as [/nix/store/mc8zvbwmqjm3rbwgvc9y6ilw5bsdgsdx-processing-4.4.10/lib/app/resources/core/library/libgluegen_rt.so, /nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib/libgluegen_rt.so, /nix/store/l67y20fliij2ix91nllprmrzrybq6xn2-pipewire-1.4.9-jack/lib/libgluegen_rt.so, /nix/store/mc8zvbwmqjm3rbwgvc9y6ilw5bsdgsdx-processing-4.4.10/lib/app/libgluegen_rt.so, /home/<REDACTED>/libgluegen_rt.so, /home/<REDACTED>/natives/linux-amd64/libgluegen_rt.so]
	at com.jogamp.common.jvm.JNILibLoaderBase.loadLibraryInternal(JNILibLoaderBase.java:634)
	at com.jogamp.common.jvm.JNILibLoaderBase.access$000(JNILibLoaderBase.java:64)
	at com.jogamp.common.jvm.JNILibLoaderBase$DefaultAction.loadLibrary(JNILibLoaderBase.java:107)
	at com.jogamp.common.jvm.JNILibLoaderBase.loadLibrary(JNILibLoaderBase.java:488)
	at com.jogamp.common.os.DynamicLibraryBundle$GlueJNILibLoader.loadLibrary(DynamicLibraryBundle.java:427)
	at com.jogamp.common.os.Platform$1.run(Platform.java:321)
	at com.jogamp.common.util.SecurityUtil.doPrivileged(SecurityUtil.java:80)
	at com.jogamp.common.os.Platform.<clinit>(Platform.java:290)
	at com.jogamp.nativewindow.NativeWindowFactory$1.run(NativeWindowFactory.java:226)
	at com.jogamp.common.util.SecurityUtil.doPrivileged(SecurityUtil.java:80)
	at com.jogamp.nativewindow.NativeWindowFactory.<clinit>(NativeWindowFactory.java:223)
	at com.jogamp.newt.NewtFactory$1.run(NewtFactory.java:69)
	at com.jogamp.common.util.SecurityUtil.doPrivileged(SecurityUtil.java:80)
	at com.jogamp.newt.NewtFactory.<clinit>(NewtFactory.java:66)
	at processing.opengl.PSurfaceJOGL.initIcons(PSurfaceJOGL.java:492)
	at processing.opengl.PSurfaceJOGL.initFrame(PSurfaceJOGL.java:146)
	at processing.core.PApplet.initSurface(PApplet.java:10234)
	at processing.core.PApplet.runSketch(PApplet.java:10140)
	at processing.core.PApplet.main(PApplet.java:9861)
A library used by this sketch relies on native code that is not available.
UnsatisfiedLinkError: Couldn't load library 'gluegen_rt' generically including [/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib, /nix/store/l67y20fliij2ix91nllprmrzrybq6xn2-pipewire-1.4.9-jack/lib, /nix/store/mc8zvbwmqjm3rbwgvc9y6ilw5bsdgsdx-processing-4.4.10/lib/app], nor as [/nix/store/mc8zvbwmqjm3rbwgvc9y6ilw5bsdgsdx-processing-4.4.10/lib/app/resources/core/library/libgluegen_rt.so, /nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib/libgluegen_rt.so, /nix/store/l67y20fliij2ix91nllprmrzrybq6xn2-pipewire-1.4.9-jack/lib/libgluegen_rt.so, /nix/store/mc8zvbwmqjm3rbwgvc9y6ilw5bsdgsdx-processing-4.4.10/lib/app/libgluegen_rt.so, /home/<REDACTED>/libgluegen_rt.so, /home/<REDACTED>/natives/linux-amd64/libgluegen_rt.so]
^C⏎
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.7, NixOS, 25.11 (Xantusia), 25.11.20260318.fea3b36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/wasfs3790vk4l52zqwccbgsbmczbd6aj-source`

### Notify maintainers

Cc @evan-goode
Cc @neobrain (sorry to ping, but you seem to also be quite involved with the package)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/501949
