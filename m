From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Wed, 08 Apr 2026 05:14:59 +0000
Message-ID: <507754.c4203994771@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4203994771
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor thing first: the PR title says "init at 0.8.8" but `package.nix` has `version = "0.8.2"` — looks like a typo in the title.

Tested building this on NixOS x86_64-linux. Found several issues — some in the package itself, some caused by the nixpkgs base revision being outdated.

**Issues in `package.nix`:**

**1. `patchShebangs` needed for `node_modules`**

Scripts in `node_modules/.bin/` have `#!/usr/bin/env node` shebangs that don't resolve in the Nix sandbox. Add to `preBuild`:

```nix
preBuild = ''
  cp -R ${frontendDeps}/node_modules .
  chmod -R u+w node_modules
  patchShebangs node_modules
  export HOME=$TMPDIR
  bun run build
'';
```

**2. `installPhase` path needs `src-tauri/` prefix**

Since `cargoRoot = "src-tauri"`, build output lands under `src-tauri/target/`, not `target/`:

```nix
mv src-tauri/target/${stdenv.hostPlatform.rust.rustcTarget}/release/bundle/deb/*/data/usr/* $out/
```

**3. `Cargo.lock` can be removed**

The `Cargo.lock` file in the package directory is identical to `src-tauri/Cargo.lock` in the source. `buildRustPackage` with `cargoHash` picks it up via `cargoRoot` automatically.

**Issues caused by outdated nixpkgs base:**

**4. onnxruntime version**

Your fork has onnxruntime 1.23.2, but Handy requires API v24 (>= 1.24). Current nixpkgs `master` already has 1.24.4. Rebasing should fix this.

**5. Vulkan API incompatibility in whisper-rs**

`whisper-rs-sys` builds bundled `whisper.cpp`/`ggml` via cmake, which picks up system Vulkan headers. On the older nixpkgs base, this causes compile errors (`unresolved imports ggml_backend_vk_*`). This might also resolve after rebasing to current `master` — worth rechecking then. If it persists, disabling `whisper-vulkan` feature is a workaround (transcription still works via ONNX Runtime).

**With fixes 1-2 and Vulkan disabled as a workaround, Handy builds and runs successfully on NixOS.**

Also a minor note: the `frontendDeps` FOD hash may differ across bun versions/platforms. The Handy repo already ships [bun2nix](https://github.com/nix-community/bun2nix) integration (`.nix/bun.nix`) which pins each dependency individually — might be worth considering as an alternative to the FOD approach.
