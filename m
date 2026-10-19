From: "luccahuguet" <luccahuguet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claude-code: add withAlsaPlugins option
Date: Mon, 19 Oct 2026 19:55:09 +0000
Message-ID: <576092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576092
X-GitHub-Login: luccahuguet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #575600. Shape agreed in https://github.com/NixOS/nixpkgs/issues/575600#issuecomment-6260881753.

On non-NixOS hosts whose ALSA config routes the default device to PipeWire (for example Ubuntu's `pipewire-alsa`), voice mode fails because alsa-lib looks for `libasound_module_pcm_pipewire.so` in its own `lib/alsa-lib`.

This adds `withAlsaPlugins ? false`. When enabled on Linux, the wrapper sets `--set-default ALSA_PLUGIN_DIR` to a `symlinkJoin` of `alsa-plugins` and `pipewire`, following `alsa-utils`. It stays off by default because it adds ~600 MiB to the closure and NixOS users don't need it. As with the `LD_LIBRARY_PATH` prefix, commands run by `claude` inherit the variable; the option's comment says so.

This touches the same wrapper lines as #569098; whichever lands second needs a one-line rebase.

## Testing (x86_64-linux, Pop!_OS 24.04, PipeWire 1.6.8)

- Default: `claude-code.drvPath` is identical to master's, so nothing rebuilds.
- `withAlsaPlugins = true`: builds; `claude --version` passes; closure 954 MiB vs 358 MiB.
- The wrapper passes the joined directory when `ALSA_PLUGIN_DIR` is unset and keeps a user-set value (checked with `strace -e execve`).
- With claude-code's alsa-lib (via `alsa-utils`' unwrapped `arecord`), capture from the PipeWire default fails without the joined directory and records with it.
- `/voice` in the built `claude`, started with `ALSA_PLUGIN_DIR` unset: records with no ALSA error.
- aarch64-darwin: evaluates, and the option has no effect there (identical `drvPath`).

## Things done

- [x] Tested using sandboxing
- [x] Built on platform: x86_64-linux
- [x] Tested basic functionality of the binary
- [x] Fits CONTRIBUTING.md

Drafted with Claude Code (Claude Opus 5.5), which also ran the tests; reviewed by me.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576092
base-commit: 03890b7255632ac0d8917058cc31c9f2fce26c0e
