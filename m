From: "Inarizxc" <Inarizxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: neohtop
Date: Wed, 03 Sep 2025 11:47:15 +0000
Message-ID: <439825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439825
X-GitHub-Login: Inarizxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Run `nixos-rebuild switch` with neohtop installed
2. Get error

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/s66vjqv78fz7pg29q7nv7mc0szx6f3kz-neohtop-1.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9d235766g7alzlalw4z8yqxql0jl2mgd-nodejs-22.18.0/bin/node"
       > node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9d235766g7alzlalw4z8yqxql0jl2mgd-nodejs-22.18.0/bin/node"
       > node_modules/@sveltejs/kit/svelte-kit.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9d235766g7alzlalw4z8yqxql0jl2mgd-nodejs-22.18.0/bin/node"
       > node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9d235766g7alzlalw4z8yqxql0jl2mgd-nodejs-22.18.0/bin/node"
       > node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9d235766g7alzlalw4z8yqxql0jl2mgd-nodejs-22.18.0/bin/node"
       > node_modules/svelte-check/bin/svelte-check: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9d235766g7alzlalw4z8yqxql0jl2mgd-nodejs-22.18.0/bin/node"
       > node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9d235766g7alzlalw4z8yqxql0jl2mgd-nodejs-22.18.0/bin/node"
       > node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9d235766g7alzlalw4z8yqxql0jl2mgd-nodejs-22.18.0/bin/node"
       > node_modules/@tauri-apps/cli/tauri.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9d235766g7alzlalw4z8yqxql0jl2mgd-nodejs-22.18.0/bin/node"
       > rebuilt dependencies successfully
       > patching script interpreter paths in node_modules
       > Finished npmConfigHook
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/src-tauri/Cargo.lock and /build/neohtop-1.2.0-vendor/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing tauriBuildHook
       > ~/source/src-tauri ~/source
       > cargo-tauri.hook cargoFlags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
       > cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
       >         Info Looking up installed tauri packages to check mismatched versions...
       >        Error Found version mismatched Tauri packages. Make sure the NPM and crate versions are on the same major/minor releases:
       > tauri (v2.0.6) : @tauri-apps/api (v2.1.1)
       For full logs, run:
         nix log /nix/store/s66vjqv78fz7pg29q7nv7mc0szx6f3kz-neohtop-1.2.0.drv
error: 1 dependencies of derivation '/nix/store/4hrfgrhzx0a6wprh2k4kzkpq8kwci3b8-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jphlms49jg0a1bgjr72vcbdcfpm78cv2-neohtop-1.2.0_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xhj2ndm9g7q94wagpxwb90n9zzmd2dc7-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q3g0s78f1naqzf2i12wmgrh7rykrqc5c-nixos-system-nixos-25.11.20250902.d0fc308.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/inari/NixOS#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.3-zen1, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`

### Notify maintainers

@emaryn

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439825
