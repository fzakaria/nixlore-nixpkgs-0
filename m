From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapfast: 0.19.0 -> 0.21.1
Date: Tue, 27 Oct 2026 19:59:15 +0000
Message-ID: <579595.r5673259848@nixpkgs.nixlore.dev>
In-Reply-To: <579595@nixpkgs.nixlore.dev>
References: <579595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579595#pullrequestreview-5673259848
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for picking this up! I built it locally on x86_64-linux. `pipewire` + `rustPlatform.bindgenHook` are needed (the bump alone fails in `libspa-sys` looking for `libpipewire-0.3`), and the metainfo install looks good. A few of the additions look unnecessary though:
- `libpulseaudio` can go entirely. The `pulseaudio` crate in `Cargo.lock` (0.3.2, pulled in by the cpal fork under `fastframe-audio`) is a pure-Rust protocol client with no libpulse dependency. The built binary neither has `libpulse` in `NEEDED` nor any `libpulse` soname to dlopen, and upstream's Arch packaging only depends on `alsa-lib` + `libpipewire`.
- `alsa-lib` / `pipewire` in `runtimeLibraries` are redundant: `libasound.so.2` and `libpipewire-0.3.so.0` are `DT_NEEDED` and both store paths are already on the binary's RUNPATH. The `LD_LIBRARY_PATH` wrapper is only needed for the dlopen'd X11/Wayland/GL libraries that were already there.

Suggested change on top of this PR:

```diff
   alsa-lib,
-  libpulseaudio,
   pipewire,
```
```diff
   runtimeLibraries = [
-    alsa-lib
-    pipewire
-    libpulseaudio
     libxkbcommon
```
```diff
       alsa-lib
       pipewire
-      libpulseaudio
       libGL
```

I built and tested it with exactly that change, so it should be good to go once applied. Video calls and audio calls work as expected, which are the new features.

(Analysis done with help from Claude Code; I reviewed and verified the results, then manually tested build and features work as expected.)
