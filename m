From: "galaxai" <galaxai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: fix node-pty C++ runtime lookup on Linux
Date: Sat, 03 Oct 2026 07:53:15 +0000
Message-ID: <569702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569702
X-GitHub-Login: galaxai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux desktop backend cannot load the bundled `node-pty` addon because its prebuilt `pty.node` depends on `libstdc++.so.6` without a runtime search path. Reproduced with T3 Code 0.0.44 and the packaged Electron 44.5.1 in `ELECTRON_RUN_AS_NODE=1` mode:
```text
ERR_DLOPEN_FAILED: libstdc++.so.6: cannot open shared object file: No such file or directory
```
`readelf -d` shows `libstdc++.so.6` in `DT_NEEDED` but no RPATH/RUNPATH; `ldd` reports it as not found. The C++ runtime is already in the application's Nix closure, but the addon cannot locate it.

### Local workaround

In the affected machine's Home Manager configuration, we wrapped the T3 Code launchers with:
```nix
--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}
```
With this search path, the same addon loads and a PTY can be spawned, resized, written to, and read from successfully.

### Proposed package fix

Add `patchelf` to Linux native build inputs and add the C++ runtime directory to the host Linux `node-pty/prebuilds/linux-<arch>/pty.node` RPATH during `postFixup`.

Keep `dontPatchELF = true` for the rest of the vendored tree, which contains foreign-platform and static native binaries. The fix selects the host's Node architecture and only runs on Linux. It requires no launcher-level `LD_LIBRARY_PATH` override, version bump, or NixOS configuration change.

### Validation

Tested on x86_64-linux (NixOS) and aarch64-darwin (Apple M1 Pro with nix-darwin), with sandboxing enabled for both builds, based on nixpkgs `624a0c72b2b25e1c99a068cdc608eef9f4eb231d` (the T3 Code recipe is identical to current master before this patch).

- Built the complete modified `t3code` package from source on both x86_64-linux and aarch64-darwin.
- Reproduced the original error under the packaged Electron 44.5.1 / Node 24.21.0 with `LD_LIBRARY_PATH`, `LD_PRELOAD`, and `NIX_LD_LIBRARY_PATH` unset.
- Confirmed that the local library-path workaround makes the original addon pass the same terminal smoke test.
- Tested the rebuilt addon's load, PTY spawn, resize, input/output, and clean exit under the same Electron runtime with all three variables unset:

  ```text
  {"electron":"44.5.1","node":"24.21.0","LD_LIBRARY_PATH":null}
  PASS: native addon loads
  PASS: PTY spawn, resize, input/output, and clean exit
  ```
- Verified `DT_RUNPATH` points to the C++ runtime and `ldd` resolves all dependencies without environment overrides.
- Ran the rebuilt CLI on both platforms: `t3 --version` returns `t3 v0.0.44`.
- On the M1 Mac, the packaged Electron also passes addon loading, PTY spawn, resize, input/output, and clean exit without library-path overrides.
- On both platforms, started the rebuilt CLI server with isolated state and verified it stays running and serves the UI with HTTP 200.
- On NixOS, started the actual rebuilt desktop launcher under Xvfb with isolated state, XDG directories, and D-Bus session; its backend stays running and serves the UI with HTTP 200, without `LD_LIBRARY_PATH`.
- Ran `nixpkgs-review pr 569702 --eval local --checkout commit --no-shell --tests --systems x86_64-linux`: **1 package built (`t3code`), 0 failures**, for PR commit `d93d1f72d7dacdb3634761369a58f07d577580ef`. The report found no attached package tests.
- Evaluated aarch64-linux (selects `linux-arm64`); this platform was not built or runtime-tested. Confirmed aarch64-darwin has an empty `postFixup` before its build and runtime tests.
- `nixfmt --check` and `git diff --check` pass.

The Electron test uses `ELECTRON_RUN_AS_NODE=1`, matching how the desktop app starts its backend. It loads the rebuilt `node-pty` addon and exercises a real bash PTY. The separate Linux desktop smoke test exercises launcher/backend startup; full GUI interaction was not tested. No system rebuild or activation of the test package was needed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - NixOS tests: not applicable; there is no dedicated T3 Code NixOS VM test in this revision.
  - Package tests at `passthru.tests`: none defined; `nixpkgs-review --tests` confirms the test list is empty.
- [x] Ran `nixpkgs-review` on x86_64-linux (1 package built, 0 failures).
- [x] Tested basic functionality of both Linux launchers: CLI server and desktop startup/HTTP response, plus Electron backend PTY operations. Darwin CLI and Electron PTY also tested; full GUI interaction remains untested.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, and maintainers/README.md.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy); this is a draft pending the submitter's review before marking ready.

### AI disclosure

The patch, test harness, commit message, and this description were prepared with Codex (GPT-6-Astra). This PR is a draft for human review before it is marked ready.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569702
base-commit: 94e73195242c0a963e79f7c725df601888133431
