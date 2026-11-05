From: "italopaesano" <italopaesano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?`x2goserver`:_every_session_fails_with_"Unable_to_get_(pseudo-)?= =?utf-8?q?randomized_starting_port_value"_=E2=80=94_`$out/X11`_is_never_c?= =?utf-8?q?reated_although_`NXLIBDIR=3D$out`?=
Date: Thu, 05 Nov 2026 19:01:23 +0000
Message-ID: <583743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583743
X-GitHub-Login: italopaesano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version

- [x] Stable (26.05)
- [x] Unstable (`master`)

Tested on `nixpkgs` rev `7dcdd87373d72e7a2173e4db02e20d3d7f495cfd` (NixOS 26.05.13446), `x2goserver` 4.1.0.5.

`master` is affected identically — re-checked against `pkgs/by-name/x2/x2goserver/package.nix` at the time of writing: line 77 is `"NXLIBDIR=${placeholder "out"}"`, and `postInstall` (lines 80-86) contains no `X11` reference. The patch proposed below applies to `master` unchanged.

## Describe the bug

With `services.x2goserver.enable = true`, **every** X2Go connection attempt fails at session startup. The same failure occurs from `x2goclient` 4.1.2.3 on NixOS and from the Windows client (`X2GoClient_latest_mswin32-setup.exe`), which is consistent with the cause being entirely server-side:
```
Connection failed. ... WARNING: determined X2Go nx-X11 path
(/nix/store/...-x2goserver-4.1.0.5/X11) does not exist. Such a setup will likely
not work correctly. /nix/store/...-x2goserver-4.1.0.5/lib/x2go/x2gosyslog: No such
file or directory ... Unable to get (pseudo-)randomized starting port value.
```
The package **builds fine**; this is purely a runtime defect. It is not the same as the already-closed #413544 (a `fixupPhase` build failure, fixed by the 4.1.0.5 bump) or #104266 (a Perl `DB.pm` backend issue).

### Root cause

Two independent defects combine. Either alone would be harmless; together they break every session.

**1. Nixpkgs: `NXLIBDIR=$out` is set, but `$out/X11` is never created.**

`package.nix` passes:
```nix
makeFlags = [
  "PREFIX=${placeholder "out"}"
  "ETCDIR=${placeholder "out"}/etc/x2go"
  "NXLIBDIR=${placeholder "out"}"
];
```
`x2goserver/bin/x2gopath.in` derives the nx-X11 directory by appending a literal `/X11` to `NXLIBDIR` (upstream 4.1.0.5):
```bash
typeset x2go_nxlib_subdir="${installed_nxlibdir#${installed_prefix}}"   # line 64 -> "" here
...
typeset x2go_nxx11path="${base}${x2go_nxlib_subdir}/X11"                # line 73 -> $out/X11
```
With `NXLIBDIR == PREFIX == $out`, `x2go_nxlib_subdir` is the empty string, so `x2go_nxx11path` becomes `$out/X11`. Nothing in `postInstall` ever creates that path — it wires nxagent up directly instead:
```nix
ln -sf ${nx-libs}/bin/nxagent $out/bin/x2goagent
```
So `$out/X11` does not exist and the existence check at line 80 (`if [ ! -e ... ]`) always fails.

**2. Upstream: 3 of the 5 `WARNING` `printf`s in `x2gopath.in` are missing `>&2`.**

In the pristine 4.1.0.5 tarball (`x2goserver/bin/x2gopath.in`, 99 lines):

| line | redirected to stderr? |
|-----:|---|
| 52 | **no** |
| 59 | yes (`>&2`) |
| 67 | yes (`>&2`) |
| 81 | **no** ← the one that fires here |
| 83 | **no** |

Line 81 therefore writes to **stdout** — the same stream on which `x2gopath` returns its result (line 90, `('lib'|'libexec') printf '%s' "${x2go_libpath}";;`).

### How that becomes fatal

Every helper resolves its own library directory via command substitution, e.g. `x2goserver/lib/x2gogetrandomport` line 20:
```bash
typeset x2go_lib_path="$(x2gopath "libexec")"
```
Because the warning lands on stdout, that variable becomes a **two-line string** — the warning text followed by the real path — so every `"${x2go_lib_path}/<helper>"` invocation points at a nonexistent path. `x2goserver/bin/x2gostartagent` lines 22-32 is where this surfaces to the user:
```bash
X2GO_LIB_PATH="$(x2gopath 'libexec')"                                     # 22  <- polluted

"${X2GO_LIB_PATH}/x2gosyslog" "${0}" 'info' "..."                         # 24  <- ENOENT

if ! SSH_PORT="$("${X2GO_LIB_PATH}/x2gogetrandomport")"; then             # 26  <- ENOENT
	typeset msg='Unable to get (pseudo-)randomized starting port value.'   # 27
	"${X2GO_LIB_PATH}/x2gosyslog" "${0}" 'err' "${msg}"                    # 28  <- ENOENT

	# Make x2goclient fail.
	echo "${msg}" >&2                                                      # 31
	exit '1'                                                               # 32
fi
```
The line numbers `bash` reports in the client-visible error — 24, 26 and 28 — correspond exactly to the three `"${X2GO_LIB_PATH}/…"` invocations above, which corroborates the mechanism.

## Steps to reproduce

The whole chain reduces to one command. No X2Go client, server or session needed.
```console
$ nix-build '<nixpkgs>' -A x2goserver
/nix/store/26r7ll32aqy8i6nkdm46dcwk6kqbfrlm-x2goserver-4.1.0.5

$ /nix/store/26r7ll32aqy8i6nkdm46dcwk6kqbfrlm-x2goserver-4.1.0.5/bin/x2gopath libexec
WARNING: determined X2Go nx-X11 path (/nix/store/26r7ll32aqy8i6nkdm46dcwk6kqbfrlm-x2goserver-4.1.0.5/X11) does not exist. Such a setup will likely not work correctly.
/nix/store/26r7ll32aqy8i6nkdm46dcwk6kqbfrlm-x2goserver-4.1.0.5/lib/x2go
```
Two lines on stdout where callers expect one. `stderr` is empty — `x2gopath libexec 2>&1 >/dev/null | wc -l` prints `0`.

Replaying exactly what `x2gostartagent` does at lines 22-32 reproduces the user-visible message in three lines of shell:
```console
$ p=/nix/store/26r7ll32aqy8i6nkdm46dcwk6kqbfrlm-x2goserver-4.1.0.5
$ X2GO_LIB_PATH="$("$p/bin/x2gopath" libexec)"
$ if ! SSH_PORT="$("${X2GO_LIB_PATH}/x2gogetrandomport")"; then
      echo "Unable to get (pseudo-)randomized starting port value."
  fi
bash: line 6: WARNING: determined X2Go nx-X11 path (/nix/store/26r7ll32aqy8i6nkdm46dcwk6kqbfrlm-x2goserver-4.1.0.5/X11) does not exist. Such a setup will likely not work correctly.
/nix/store/26r7ll32aqy8i6nkdm46dcwk6kqbfrlm-x2goserver-4.1.0.5/lib/x2go/x2gogetrandomport: No such file or directory
Unable to get (pseudo-)randomized starting port value.
```
Note how `bash` echoes the **entire two-line value** as the command it tried to execute: the warning text is literally part of the attempted path. (The `line N` number depends on how the snippet is pasted.)

> **When reproducing on a machine that already has x2goserver in its system profile:** the helpers resolve `x2gopath` through `PATH`, so a *patched* `x2gopath` in `/run/current-system/sw/bin` will mask the bug and make the stock helpers appear to work. Invoke the store path explicitly, as above.

## Expected behaviour

`x2gopath <selector>` prints exactly one line — the requested path — on stdout, and X2Go sessions start.

## Relevant log output

Client-side, from `x2goclient`:
```
Connection failed. /nix/store/...-x2goserver-4.1.0.5/bin/.x2gostartagent-wrapped: line 24:
WARNING: determined X2Go nx-X11 path (/nix/store/...-x2goserver-4.1.0.5/X11) does not exist.
Such a setup will likely not work correctly.
/nix/store/...-x2goserver-4.1.0.5/lib/x2go/x2gosyslog: No such file or directory
... (repeats for lines 26 and 28) ...
Unable to get (pseudo-)randomized starting port value.
```
## Additional context — proposed fix

Creating `$out/X11` as a symlink to the nx-X11 directory inside `nx-libs` removes the cause: the path exists, the warning never fires, stdout is clean again.
```diff
   postInstall = ''
     mv $out/etc/x2go/x2goserver.conf{,.example}
     mv $out/etc/x2go/x2goagent.options{,.example}
+    # x2gopath derives the nx-X11 dir as "$NXLIBDIR/X11" and warns on stdout if it
+    # is missing, which corrupts every `$(x2gopath ...)` in the package's helpers.
+    ln -s ${nx-libs}/lib/nx/X11 "$out/X11"
     ln -sf ${nx-libs}/bin/nxagent $out/bin/x2goagent
```
**The symlink target matters.** It must be `${nx-libs}/lib/nx/X11` — the directory that actually holds `libX11.so.6` — and *not* the `nx-libs` root. Before commit 6f23c6b0a (see history below) `NXLIBDIR` was `${nx-libs}/lib/nx`, so the nx-X11 directory upstream intends is `${nx-libs}/lib/nx/X11`. Pointing `$out/X11` at the `nx-libs` root would satisfy the existence check at line 80 — stdout becomes clean and sessions start — but `x2gopath nx-x11` and `x2gopath xinerama` would then return the wrong directory, and that path feeds `NX_LIBS` / `LD_LIBRARY_PATH` in `x2goruncommand`. `${nx-libs}/X11` does not exist.

The symlink satisfies the `[ -d ]` check at `x2gopath.in` line 82, since `-d` dereferences symlinks.

### Before / after, same reproducer

Stock package:
```console
$ p=/nix/store/26r7ll32aqy8i6nkdm46dcwk6kqbfrlm-x2goserver-4.1.0.5
$ X2GO_LIB_PATH="$("$p/bin/x2gopath" libexec)"
$ SSH_PORT="$("${X2GO_LIB_PATH}/x2gogetrandomport")" || echo FAILED
bash: ...: No such file or directory
FAILED
```
With the patch applied via an overlay:
```console
$ f=/nix/store/l7p881k68h7iha5337gf20clc825f65r-x2goserver-4.1.0.5
$ ls -ld "$f/X11"
X11 -> /nix/store/f3i9w0qxyknkqnlq5zg2hk3d6zvb4lrd-nx-libs-3.5.99.26/lib/nx/X11

$ ls "$f/X11/"
libX11.so.6
libX11.so.6.3.0

$ "$f/bin/x2gopath" libexec
/nix/store/l7p881k68h7iha5337gf20clc825f65r-x2goserver-4.1.0.5/lib/x2go

$ "$f/bin/x2gopath" nx-x11
/nix/store/l7p881k68h7iha5337gf20clc825f65r-x2goserver-4.1.0.5/X11

$ X2GO_LIB_PATH="$("$f/bin/x2gopath" libexec)"
$ SSH_PORT="$("${X2GO_LIB_PATH}/x2gogetrandomport")" && echo "SSH_PORT=$SSH_PORT"
SSH_PORT=59694
```
On a running host rebuilt with that overlay, session startup — which previously never got past `x2gostartagent` — reaches the agent:
```
Nov 05 08:08:24 host .x2gostartagent-wrapped[382061]:
    successfully started X2Go Agent session with ID quinzi-127-1793862502_stDMATE_dp24
```
To be precise about the limits of that last test: on that host the session still did not fully come up, because of an unrelated `sshd` `PermitOpen` restriction in the machine's own configuration that blocked `nxproxy`'s forward to the agent's randomly-chosen port. That is a site configuration matter. What the patch demonstrably fixes is the packaging bug that prevented `x2gostartagent` from ever reaching the point of allocating a port.

### History — the current form came from a partial fix, and the symptom was already reported

The current `NXLIBDIR=${placeholder "out"}` was introduced by commit `6f23c6b0a` ("x2goserver: fix build", #426799, 2025-07-20):
```diff
-    "NXLIBDIR=${nx-libs}/lib/nx"
+    "NXLIBDIR=${placeholder "out"}"
```
That change was a response to a report in the comments of #418311, where @N-Parsons observed that the package built but did not work, with paths concatenated nonsensically:

> it's using `/nix/store/…-x2goserver-4.1.0.5` + `nix/store/…-nx-libs-3.5.99.26/lib/nx/X11` instead of `/nix/store/…-nx-libs-3.5.99.26/lib/nx/X11`

That is the arithmetic of lines 64 and 73 with the old `NXLIBDIR`: the prefix-strip is a no-op because `${nx-libs}/lib/nx` does not start with `$out`, so `base` gets the whole nx-libs store path appended to it. In that thread the symptom was attributed to `DESTDIR` in the install flags (referencing #65718), which does not appear to be the cause.

So `NXLIBDIR=$out` **did** fix the shape of the path — it is now a clean `$out/X11` — but nothing creates that directory, so line 80's existence check still fails and stdout is still polluted. The bug moved rather than being removed: the nx-X11 path was unusable before #426799 and is merely absent after it, and in both states every `$(x2gopath …)` in the package ends up with a two-line value. The one-line symlink proposed above is the missing half of #426799.

This also answers, by elimination, why reverting `NXLIBDIR` to `${nx-libs}/lib/nx` is not an option: that is precisely the state that was already reported broken.

### Upstream

The missing `>&2` at lines 52/81/83 of `x2gopath.in` looks like an oversight, given that the two adjacent warnings in the same structure do redirect. It is worth reporting upstream as well, since it turns any legitimate path warning into a hard failure of every helper.

I could not check whether current upstream has fixed this: `code.x2go.org` is behind Anubis anti-bot protection and I found no authoritative Git mirror (only third-party distro packaging repos).

## Notify maintainers

`meta.maintainers` is empty — `averelld` was dropped in `29a69cb82` / #495511 (March 2026), so there is no current maintainer to ping.

@N-Parsons reported the same functional breakage in the comments of #418311 and may want to confirm whether the proposed symlink resolves it on their side.

Other recent touches, per PR history: #426799 (`x2goserver: fix build` — introduced the current `NXLIBDIR=$out`), #418311 (`4.1.0.3 -> 4.1.0.5`), #493316 (`x2goserver: refactor`), #429240 (`nixos/x2goserver: add package option`).

### Duplicate check

Searched `NixOS/nixpkgs` issues and PRs for `x2gopath`, `NXLIBDIR`, `nx-X11`, `x2gostartagent`, `x2goserver X11`, `x2goserver nx-libs`, `randomized starting port` and `nx-X11 path does not exist`: no issue or PR reports this. The only two open issues matching `x2goserver` are unrelated tracking issues (#144575, #208242). #413544 and #104266 are closed and are different problems.

## Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.05 (Yarara), 26.05.13446.7dcdd87373d7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/9k1pca6lb6pjz4lr5ssaq754zvr1vlsd-nixos-26.05/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583743
