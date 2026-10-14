From: "Chaosnico9000" <Chaosnico9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bun: native Node-API addons that need libstdc++ (e.g. sharp) fail to load, while nodejs loads them
Date: Wed, 14 Oct 2026 12:21:16 +0000
Message-ID: <573990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573990
X-GitHub-Login: Chaosnico9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`bun` from nixpkgs cannot load prebuilt Node-API addons that link against `libstdc++.so.6`, for example `sharp`. `nodejs` from nixpkgs loads the same addon from the same `node_modules`.

The difference is in the binaries, not in the addon. `node` lists `libstdc++.so.6` as `DT_NEEDED`, so the library is already loaded when the addon is `dlopen`ed. The upstream bun binary links its C++ runtime statically. After `autoPatchelfHook`, its `DT_NEEDED` contains only glibc libraries and its RUNPATH is empty. So nothing in the process provides `libstdc++.so.6`, and the addon's own `$ORIGIN`-relative RUNPATH doesn't contain it.

[`pkgs/by-name/bu/bun/package.nix` L19-L40](https://github.com/NixOS/nixpkgs/blob/304a6b2354a9dca62dd86e31e52f0dbac7f947ad/pkgs/by-name/bu/bun/package.nix#L19-L40) uses `stdenvNoCC`, and its only `buildInputs` entry is `openssl`.

### Steps to reproduce

With `LD_LIBRARY_PATH` unset:

```sh
mkdir sharp-test && cd sharp-test
echo '{ "dependencies": { "sharp": "0.35.5" } }' > package.json
nix run nixpkgs#bun -- install
nix run nixpkgs#bun -- -e 'require("sharp"); console.log("ok")'      # fails
nix shell nixpkgs#nodejs -c node -e 'require("sharp"); console.log("ok")'   # ok
```

### Expected behaviour

`bun` loads the addon, like `node` does.

### Screenshots

_No response_

### Relevant log output

```console
error: Could not load the "sharp" module using the linux-x64 runtime
ERR_DLOPEN_FAILED: libstdc++.so.6: cannot open shared object file: No such file or directory
Possible solutions:
- Manually install libvips >= 8.18.7
...
Bun v1.4.2 (Linux x64)
```

### Additional context

I tested two changes on a copy of `bin/bun`:

- `patchelf --add-rpath ${stdenv.cc.cc.lib}/lib` alone: still fails. The executable's RUNPATH is not used to find the dependencies of a library loaded later.
- In addition, `patchelf --add-needed libstdc++.so.6`: `sharp` loads, and bun otherwise runs normally.

So one possible fix is to add `stdenv.cc.cc.lib` and give the binary `libstdc++.so.6` as `DT_NEEDED`, which is what `node` effectively has. The alternative, a wrapper that prefixes `LD_LIBRARY_PATH`, also works, but it leaks into every child process that bun starts.

Several packages that embed or call bun have already worked around this one by one: opencode (#432051, `LD_LIBRARY_PATH` wrapper), equibop (#490307), kiro-cli (#545426 and #551010, an FHS environment for the embedded bun). Fixing it in `bun` itself would cover `bun install` and `bun run` with native addons in general.

Disclosure: the investigation, the reproduction and this report were done with an AI assistant (Claude Code, model Claude Opus 5.5). I reviewed the report before posting and can answer questions about it.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.54.1-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20261010.6510408`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.2`
- nixpkgs: `/nix/store/rhsxvv1380jmchb5p3a43d24mhlmp2ry-source`

### Notify maintainers

@DAlperin @jk @thilobillerbeck @cdmistman @diogomdp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573990
