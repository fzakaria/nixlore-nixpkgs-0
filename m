From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Fri, 11 Sep 2026 11:45:49 +0000
Message-ID: <544033.rc3988804945@nixpkgs.nixlore.dev>
In-Reply-To: <544033.rc3986402583@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.rc3986402583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3988804945
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix

@K900
Sorry, English is not my first language. I can assure you that Cantor works fine on my device. I tested all backends (Julia, Python, R, etc.) myself. I also checked the linkings with ldd and readelf, and read the build logs. There was nothing to worry about. The build is indeed safe both at build time and at runtime. I asked an LLM to explain the situation more thoroughly. I hate LLMs too. This is just because of the language barrier. Hope it clears things up:

Sorry for rushing! Take all the time you need to poke around. 

To save you some reverse-engineering time, here is the exact breakdown of what happens during the build and why `-rpath-link` is needed:

### 1. The Build-Time Linker Conflict
- When `Cantor` builds `cantor_juliabackend.so`, it links against `Qt6::DBus`, which transitively depends on `libglib-2.0.so`.
- `libglib-2.0.so` requires versioned PCRE2 symbols (`pcre2_compile_8@PCRE2_10.47`).
- At the same time, `FindJulia.cmake` resolves Julia's internal library path and adds `-L${julia}/lib/julia` to the link command.
- Inside `${julia}/lib/julia/`, Julia bundles its own internal `libpcre2-8.so` (which lacks Nixpkgs' `@PCRE2_10.47` symbol versions).
- Because CMake places target `-L` directories before the compiler wrapper's standard library directories, GNU `ld` searches `-L${julia}/lib/julia` first to satisfy `glib`'s secondary `DT_NEEDED` dependency. It picks up Julia's bundled PCRE2 instead of Nixpkgs' PCRE2, resulting in:
```
undefined reference to `pcre2_compile_8@PCRE2_10.47' in libglib-2.0.so
```
### 2. Why `-rpath-link` Fixes It Cleanly
- `-Wl,-rpath-link,${pcre2}/lib` explicitly tells the link editor (`ld`) where to look for **indirect/transitive** dependencies first, preventing `-L${julia}/lib/julia` from shadowing Nixpkgs' `pcre2`.
- Unlike `-rpath`, `-rpath-link` is **build-time only**. It does not write to `DT_RPATH` or `DT_RUNPATH` in the resulting ELF binaries (verified with `patchelf --print-rpath`).

### 3. Runtime Safety & Process Isolation
- **Cantor GUI process:** Does not link or load Julia's internal libraries. It only loads Nixpkgs' `pcre2`.
- **Julia execution:** Runs entirely out-of-process inside `cantor_juliaserver` via `QProcess`.
- Because they run in separate process address spaces, there is no runtime symbol conflict between Julia's internal runtime and the Qt/GLib environment.
