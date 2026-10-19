From: "davidsloiko" <davidsloiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude-code: wrapper exports alsa-lib on LD_LIBRARY_PATH to every child process, breaking programs built against an older glibc
Date: Mon, 19 Oct 2026 22:00:43 +0000
Message-ID: <576136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576136
X-GitHub-Login: davidsloiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On Linux, the `claude-code` wrapper adds `--prefix LD_LIBRARY_PATH : ${alsa-lib}/lib` ([package.nix#L62](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cl/claude-code/package.nix#L62), added in #518983 so voice mode's embedded `audio-capture.node` finds `libasound.so.2`).

Claude Code runs every shell command, hook and MCP server with its own environment, so this alsa-lib — built against the newest glibc — is put in front of unrelated programs. Any program linked against an older glibc that loads libasound then fails to start.

### Steps to reproduce

On NixOS 26.05 with `claude-code` from nixos-unstable, ask Claude Code to run Chromium from the stable channel through its Bash tool:

```
chromium --version
.../glibc-2.42-100/lib/libm.so.6: version `GLIBC_2.43' not found (required by .../alsa-lib-1.2.16.1/lib/libasound.so.2)
```

It works after `unset LD_LIBRARY_PATH`.

### Suggested fix

`audio-capture.node` has `DT_NEEDED libasound.so.2` and no RPATH, and Bun `dlopen`s it from the main executable. glibc consults the executable's `DT_RPATH` (but not its `DT_RUNPATH`) when resolving that module's dependencies, so the prefix can be replaced with:

```nix
runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
patchelfFlags = [ "--force-rpath" ];
```

autoPatchelf then sets `DT_RPATH` on `.claude-wrapped`. With `LD_DEBUG=libs`, the extracted module resolves `libasound.so.2` via `(RPATH from file ...)`, and child processes no longer inherit alsa-lib. Plain `DT_RUNPATH` (patchelf's default) does not work for this lookup. I'm running this as an override with `claude-code` 2.1.300 and the wrapper no longer exports `LD_LIBRARY_PATH`; I couldn't exercise `/voice` itself (headless machine, no microphone).

Related: #575600 (it would be affected the same way if `ALSA_PLUGIN_DIR` were exported).

### Metadata

- system: `x86_64-linux`
- host os: NixOS 26.05
- nixpkgs: nixos-unstable `fe13242281a67641c0102cdb1087f0ebe586c7df`; still present on master
- package: `claude-code` 2.1.300

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576136
