From: "Luunae" <Luunae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: wrapper exports alsa-lib on LD_LIBRARY_PATH to every child process, breaking programs built against an older glibc
Date: Wed, 28 Oct 2026 10:30:43 +0000
Message-ID: <576136.c6466651930@nixpkgs.nixlore.dev>
In-Reply-To: <576136@nixpkgs.nixlore.dev>
References: <576136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576136#issuecomment-6466651930
X-GitHub-Login: Luunae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here: NixOS 26.05, `claude-code` 2.1.283 from nixos-unstable. Nix-built Electron 43 and Playwright's Chromium launched from the Bash tool both failed with ``version `GLIBC_2.43' not found (required by …/alsa-lib-1.2.16.1/lib/libasound.so.2)``.

A heads-up on the suggested fix: the `DT_RPATH` route is the one tried in #569098, which was closed because patchelf leaves `DT_VERDEF` stale (NixOS/patchelf#664) and newer releases segfault. I hit the first part on x86_64 with 2.1.283: after `patchelf --force-rpath --set-rpath`, `DT_VERDEF` still points at the old `.gnu.version_d` address (0x207fd8, while the section moved to 0x20e890). The binary runs, but only by luck.

What fixed it for me without touching the binary: build `claude-code` against the system channel's `alsa-lib`, so the library the wrapper puts on `LD_LIBRARY_PATH` matches the glibc of the programs that inherit it. `claude` itself runs on the newer glibc and loads the older-built libasound fine.

```nix
claude-code = unstable.claude-code.override { alsa-lib = pkgs.alsa-lib; };
```

Checked after the change:
- the 26.05 Electron starts with the wrapper's `LD_LIBRARY_PATH`
- the embedded `audio-capture.node` (carved out of the binary; `DT_NEEDED libasound.so.2`, no RPATH or RUNPATH) still resolves `libasound.so.2` from it
- `.claude-wrapped` is byte-identical to the stock build

This only helps mixed-channel setups; the variable still leaks to children. For anyone on unstable, it's a workaround rather than a fix.
