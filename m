From: "rclement" <rclement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Thu, 08 Oct 2026 10:49:07 +0000
Message-ID: <537215.c6058209723@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-6058209723
X-GitHub-Login: rclement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: the latest release (2.26454.2) builds and runs fine (tested launch and chat) with one extra dependency: `pipewire`.

According to Claude Code AI agent,

> The new `claude-native-binding.node` links `libpipewire-0.3.so.0` (it uses PipeWire via the xdg-desktop-portal ScreenCast interface for Wayland computer use), so `autoPatchelfHook` fails without it:
```
error: auto-patchelf could not satisfy dependency libpipewire-0.3.so.0 wanted by
.../lib/claude-desktop/resources/app.asar.unpacked/node_modules/@ant/claude-native/claude-native-binding.node
```
Fix: add `pipewire` to the function arguments and to `buildInputs`:
```diff
   alsa-lib,
+  pipewire,
   libxkbcommon
 ...
       alsa-lib
+      pipewire
       libxkbcommon
```
Full build log
```
       > setting RPATH to: /nix/store/wmqpr1cgqfyliinpzhfqcwmj9b4csh85-gcc-15.3.0-libgcc/lib
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libpipewire-0.3.so.0 wanted by /nix/store/j4y22512jl60fjz5i1rp16dvs20fg52m-claude-desktop-2.26454.2/lib/claude-desktop/resources/app.asar.unpacked/node_modules/@ant/claude-native/claude-native-binding.node
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
         nix log /nix/store/8w65bfcs15jxj915baxy2alzsmw33a5k-claude-desktop-2.26454.2.drv
error: Cannot build '/nix/store/w0jrk8mnxpkdk8072s7c8gc5d1bpfrz9-claude-desktop-fhsenv-2.26454.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/izm150q61kvs1v8ayizshd54rlbkscjj-claude-desktop-fhsenv-2.26454.2
error: Cannot build '/nix/store/wxin6j4in7s4ihrgc3k1sd3zspah6zfp-claude-desktop-2.26454.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4xs852gd9lps8qm2gkwfkb6ls0q29vnd-claude-desktop-2.26454.2
```
