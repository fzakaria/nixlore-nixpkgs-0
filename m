From: "yebei199" <yebei199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?reqable:_`mcp-server`_is_broken_=E2=80=94_autoPatchelfHook_clob?= =?utf-8?q?bers_the_Dart_AOT_trailer?=
Date: Fri, 10 Jul 2026 07:43:29 +0000
Message-ID: <540235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540235
X-GitHub-Login: yebei199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Describe the bug

`reqable` ships an MCP server at `share/reqable/mcp-server`. It is a Dart
**self-contained AOT executable**: the runtime locates its own embedded snapshot by
reading a 16-byte trailer at the very end of the file (8-byte snapshot offset,
followed by the magic `dc dc f6 f6` and 4 bytes of padding).

`autoPatchelfHook` rewrites the ELF and appends section headers **to the end of the
file**, overwriting that trailer. The runtime can no longer find its snapshot, so it
silently degrades into a generic `dart` CLI and prints a usage message instead of
speaking MCP over stdio.

The GUI (`bin/reqable`) is unaffected — only `mcp-server` is.

### Steps to reproduce
```console
$ nix-build '<nixpkgs>' -A reqable
$ ./result/share/reqable/mcp-server
Usage: dart [<vm-flags>] <dart-script-file> [<script-arguments>]

Executes the Dart script <dart-script-file> with the given list of <script-arguments>.
...
```
Expected: the process waits on stdin for JSON-RPC and logs from `mcp_dart`.

Confirming the trailer is the difference — the last 8 bytes should be `dcdcf6f600000000`:
```console
# in the upstream .deb, before patchelf
$ tail -c 8 usr/share/reqable/mcp-server | od -An -tx1 | tr -d ' \n'
dcdcf6f600000000

# in the nixpkgs build, after patchelf
$ tail -c 8 result/share/reqable/mcp-server | od -An -tx1 | tr -d ' \n'
0600000020000000
```
The snapshot payload itself survives, which is why re-appending the trailer is enough.
`patchelf` does rewrite 14121 bytes in the ELF, but the last one it touches is at
offset 4839089, while the trailer says the snapshot starts at 4849664 — every
modification lands *before* the snapshot, so the recorded offset is still correct.

A caveat for anyone reproducing this: running the unpatched `.deb` binary via
`ld-linux.so` does **not** work either, because the Dart runtime resolves its own path
through `/proc/self/exe`, which then points at the loader. Compare the trailing bytes
instead.

### Downstream fix that works

Restore the trailer after patchelf runs. Ordering matters: `runHook postFixup`
evaluates the `$postFixup` variable *before* the `postFixupHooks` array, and
`autoPatchelfHook` registers itself in the latter — so a naive `postFixup` gets
clobbered again. `dontAutoPatchelf` plus an explicit `autoPatchelf` call fixes the order.
```nix
postInstall = ''
  tail -c 16 "$out/share/reqable/mcp-server" > "$NIX_BUILD_TOP/mcp-trailer"
'';

dontAutoPatchelf = true;

postFixup = ''
  autoPatchelf "$out"

  chmod +w "$out/share/reqable/mcp-server"
  cat "$NIX_BUILD_TOP/mcp-trailer" >> "$out/share/reqable/mcp-server"

  if [ "$(tail -c 8 "$out/share/reqable/mcp-server" | od -An -tx1 | tr -d ' \n')" != "dcdcf6f600000000" ]; then
    echo "reqable: failed to restore the mcp-server AOT trailer" >&2
    exit 1
  fi
'';
```
Two things worth considering on top of the fix:

- `mcp-server` is not exposed in `$out/bin`, so MCP client configs must reference a
  hash-bearing store path that breaks on every update. A `bin/reqable-mcp-server`
  symlink would help. It has to be a symlink rather than a `makeWrapper` script —
  a wrapper breaks the `/proc/self/exe` lookup the runtime relies on.
- This failure is silent. Any package shipping a Dart AOT self-contained executable
  through `autoPatchelfHook` will hit it, and the binary keeps "working" in the sense
  that it starts and exits 0. `autoPatchelfHook` could plausibly detect and preserve a
  trailing AOT snapshot, or at least warn.

I'm happy to open a PR with the fix if that's welcome.

### Metadata

- nixpkgs revision: `e8273b29fe1390ec8d4603f2477357555291432e` (26.11pre1025900)
- package: `pkgs/by-name/re/reqable/package.nix`, version 3.2.3
- nix: 2.34.7, patchelf: 0.15.2
- system: `x86_64-linux`

### Notify maintainers

@chillcicada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540235
