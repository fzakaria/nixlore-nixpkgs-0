From: "assawalhy" <assawalhy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord (linux): EPIPE/EIO crash when launched with a dead stdout pipe
Date: Tue, 06 Oct 2026 10:25:56 +0000
Message-ID: <570831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570831
X-GitHub-Login: assawalhy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`discord` on **x86_64-linux** can fail to start with a modal *"A JavaScript error occurred in the main process — Uncaught exception: Error: write EPIPE"* dialog, one per log line. The same root cause is already fixed on Darwin by #532084, but the Linux wrapper has no equivalent guard.

`pkgs/applications/networking/instant-messengers/discord/linux.nix` wraps the binary with `wrapProgramShell` and never touches stdio. When Discord is started by a launcher that gives the child a stdout **pipe whose reader has already exited** (e.g. some desktop-shell app launchers), Node's `process.stdout` write raises `EPIPE`, Electron escalates it to an uncaught exception, and the main process shows the error dialog instead of starting.

## Reproduction

Verified on `nixos-26.05`, `discord-1.0.156`, x86_64-linux. A dead pipe is enough to trigger it — no desktop environment involved:

```console
$ Discord | head -0        # reader exits immediately, closing the pipe
Discord 1.0.156
Exception ignored on flushing sys.stdout:
BrokenPipeError: [Errno 32] Broken pipe
$ echo $?
120                        # dead in 0s
```

The dialog text:

```
A JavaScript error occurred in the main process

Uncaught exception:
Error: write EPIPE
    at afterWriteDispatched (node:internal/stream_base_commons:159:15)
    at writeGeneric (node:internal/stream_base_commons:150:3)
    at Socket._writeGeneric (node:net:1026:11)
    at Socket._write (node:net:1038:8)
    at writeOrBuffer (node:internal/streams/writable:570:12)
    at _write (node:internal/streams/writable:499:10)
    at Writable.write (node:internal/streams/writable:508:10)
    at console.value (node:internal/console/constructor:313:16)
    at console.warn (node:internal/console/constructor:423:26)
    at console.warn (…/discord-1.0.156/opt/Discord/resources/app.asar/js/…/bundle:491:50482)
```

Note the stack originates in the shipped `app.asar`, so this is upstream Electron/Discord behaviour — the packaging problem is only that nothing neutralises stdout before the first log write.

## Suggested fix

Add the same guard #532084 uses for Darwin, to the `wrapProgramShell` call in `linux.nix`:

```diff
     wrapProgramShell $out/opt/${binaryName}/${binaryName} \
         "''${gappsWrapperArgs[@]}" \
+        --run '[ -t 1 ] || exec > /dev/null 2>&1' \
         --add-flags "…" \
```

### Why the guard must come before the `--run` helpers

Patching only the final `exec -a "$0" …` line is **not** sufficient. The wrapper runs two helpers ahead of that exec:

```bash
…/disable-breaking-updates.py/bin/disable-breaking-updates.py
…/discord-stage-modules $out/opt/${binaryName}/modules
exec -a "$0" "$out/opt/${binaryName}/${binaryName}-wrapped" … "$@"
```

They inherit the same broken stdout, and the Python helper dies first with its own `BrokenPipeError`, before Electron ever starts. A `--run` guard injected by `wrapProgramShell` lands ahead of all of them, which is why it works.

### A/B verification

Launched under a dead pipe (`| head -0`), reading `PIPESTATUS[0]`; `124` means the wrapper was still alive at the timeout (i.e. no crash):

| wrapper | result |
|---|---|
| stock Linux | `rc=120` after 0s — **crashed** |
| + `[ -t 1 ] \|\| exec > /dev/null 2>&1` | `rc=124` after 14s — **survived** |

The guard is inert when a real tty is attached. Under a pty (`script -qec`), the guarded wrapper still prints its normal startup output, so interactive debugging output is preserved:

```console
$ script -qec "…/discord-1.0.156/opt/Discord/Discord --version" /dev/null
[Nix] Disabling updates already done
Discord 1.0.156
App ready
```

Redirecting to `/dev/null` costs nothing in diagnostics: Discord writes its own logs to `~/.config/discord/logs/` regardless.

## Notes

- The same `EIO` variant is reachable on Linux too — if stdout is a **pty** whose master side has gone away, writes fail with `EIO` rather than `EPIPE`, and the dialog reads `Error: write EIO` from `console.log`. The guard covers both.
- Other Electron apps in nixpkgs likely have the same exposure; this report is scoped to `discord` since that is what I hit and verified.

## Related

- #532084 — fixes this for Darwin (`--run '[ -t 1 ] || exec > /dev/null 2>&1'`), same root cause.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570831
