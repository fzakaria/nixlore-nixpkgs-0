From: "sfulham" <sfulham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hypr-plugins/hyprtrails: fails to build
Date: Tue, 22 Jul 2025 01:54:24 +0000
Message-ID: <427292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427292
X-GitHub-Login: sfulham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When rebuilding, hyprtrails fails to build.

### Steps to reproduce

Add hyprtrails to your nix packages list, and rebuild.

### Expected behaviour

It should successfully build

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/83k1n6g8vy850w191pq6s88ys52rir40-hyprtrails-0.49.0-fix.drv' failed with exit code 2;
       last 25 log lines:
       >       |                                                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/hyprtrails/main.cpp: In function 'void initGlobal()':
       > /build/hyprtrails/main.cpp:90:33: error: 'struct SShader' has no member named 'proj'
       >    90 |     g_pGlobalState->trailShader.proj      = glGetUniformLocation(prog, "proj");
       >       |                                 ^~~~
       > /build/hyprtrails/main.cpp:91:33: error: 'struct SShader' has no member named 'tex'
       >    91 |     g_pGlobalState->trailShader.tex       = glGetUniformLocation(prog, "tex");
       >       |                                 ^~~
       > /build/hyprtrails/main.cpp:92:33: error: 'struct SShader' has no member named 'color'
       >    92 |     g_pGlobalState->trailShader.color     = glGetUniformLocation(prog, "color");
       >       |                                 ^~~~~
       > /build/hyprtrails/main.cpp:93:33: error: 'struct SShader' has no member named 'texAttrib'
       >    93 |     g_pGlobalState->trailShader.texAttrib = glGetAttribLocation(prog, "colors");
       >       |                                 ^~~~~~~~~
       > /build/hyprtrails/main.cpp:94:33: error: 'struct SShader' has no member named 'posAttrib'
       >    94 |     g_pGlobalState->trailShader.posAttrib = glGetAttribLocation(prog, "pos");
       >       |                                 ^~~~~~~~~
       > /build/hyprtrails/main.cpp:95:33: error: 'struct SShader' has no member named 'gradient'
       >    95 |     g_pGlobalState->trailShader.gradient  = glGetUniformLocation(prog, "snapshots");
       >       |                                 ^~~~~~~~
       > make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:121: CMakeFiles/hyprtrails.dir/trail.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:107: CMakeFiles/hyprtrails.dir/main.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprtrails.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/83k1n6g8vy850w191pq6s88ys52rir40-hyprtrails-0.49.0-fix.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-cachyos, NixOS, 25.05 (Warbler), 25.05.20250424.f771eb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source

### Notify maintainers

@donovanglover @fufexan @johnrtitor @khaneliman @NotAShelf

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427292
