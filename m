From: "al1h3n" <al1h3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aw-server-rust activitywatch ctivitywatch-watcher-aw-watcher-afk
Date: Thu, 28 May 2026 06:58:27 +0000
Message-ID: <525126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525126
X-GitHub-Login: al1h3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Steps to reproduce

1. You can see all file in my repository gitlab.com/al1h3n/molnixos
2. In file activity-watch.nix (home-module) I enabled activity-watch:
{ pkgs, ... }: {
  services = {
    activitywatch = {
      enable = true;
      watchers = {
        aw-watcher-window = {
          package = pkgs.aw-watcher-window-wayland;
          executable = "aw-watcher-window-wayland";
        };
        aw-watcher-afk = {
          package = pkgs.activitywatch;
          executable = "aw-watcher-afk";
        };
      };
    };
  };
}
3. I tried just installing the package, use different packages, but nothing works.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/g03ldcxnbk2b598p7g3qih5r9ynx4jc4-aw-webui-0.13.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/n26wli9gfzzc70xaspkvv7qm47rc3hav-aw-webui-0.13.2
       Last 25 log lines:
       > Error: Cannot find module 'vue-template-compiler'
       > Require stack:
       > - /build/aw-webui/node_modules/@vue/vue2-jest/lib/process.js
       > - /build/aw-webui/node_modules/@vue/vue2-jest/lib/index.js
       > - /build/aw-webui/node_modules/jest-util/build/requireOrImportModule.js
       > - /build/aw-webui/node_modules/jest-util/build/index.js
       > - /build/aw-webui/node_modules/@jest/core/build/FailedTestsInteractiveMode.js
       > - /build/aw-webui/node_modules/@jest/core/build/plugins/FailedTestsInteractive.js
       > - /build/aw-webui/node_modules/@jest/core/build/watch.js
       > - /build/aw-webui/node_modules/@jest/core/build/cli/index.js
       > - /build/aw-webui/node_modules/@jest/core/build/index.js
       > - /build/aw-webui/node_modules/jest-cli/build/run.js
       > - /build/aw-webui/node_modules/jest-cli/build/index.js
       > - /build/aw-webui/node_modules/jest-cli/bin/jest.js
       > - /build/aw-webui/node_modules/jest/bin/jest.js
       >     at Module._resolveFilename (node:internal/modules/cjs/loader:1476:15)
       >     at wrapResolveFilename (node:internal/modules/cjs/loader:1049:27)
       >     at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1073:10)
       >     at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1094:12)
       >     at Module._load (node:internal/modules/cjs/loader:1262:25)
       >     at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
       >     at Module.require (node:internal/modules/cjs/loader:1576:12)
       >     at require (node:internal/modules/helpers:153:16)
       >     at Object.<anonymous> (/build/aw-webui/node_modules/@vue/vue2-jest/lib/process.js:1:29)
       >     at Module._compile (node:internal/modules/cjs/loader:1830:14)
       For full logs, run:
         nix log /nix/store/g03ldcxnbk2b598p7g3qih5r9ynx4jc4-aw-webui-0.13.2.drv
error: Cannot build '/nix/store/a5rzw9l798f8dycgj87grnw28s6wxkr8-aw-server-rust-0.13.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/37b4fr58fqnck2154b0pd47xb2i3ylqx-aw-server-rust-0.13.2
error: Build failed due to failed dependency
error: Cannot build '/nix/store/ghj53jay6i5q5m88nwy5s5c4gc91qkhf-activitywatch-0.13.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pp4hk0z7j9hgnmma2nx6zbs33jby0nmj-activitywatch-0.13.2
error: Build failed due to failed dependency
error: Cannot build '/nix/store/pm6q7ibflmq858qpbfl1i3brbl5cyjk3-activitywatch-watcher-aw-watcher-afk.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hdavj2hyr2991cflm0bqdqb2mifhdbjc-activitywatch-watcher-aw-watcher-afk.service
error: Cannot build '/nix/store/bs7ypn7wzfrx2k9sf5bd0l0vfzvr00j3-activitywatch.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x2qfgqg6d44w3xgx8xkcs8xmhlr6f2y7-activitywatch.service
error: Build failed due to failed dependency
error: Cannot build '/nix/store/gkl2nc3wbnd81cx640wqjsbs17lm4syd-home-manager-files.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n2x4fshava7x6r58xanld2rz8myz65k0-home-manager-files
error: Build failed due to failed dependency
error: Cannot build '/nix/store/fk2ih79lcbf3xpvlbxf3wxxsp2jlwmgh-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2gy793pb4zsf6h90pvqc67jhzvis4gxs-home-manager-generation
error: Build failed due to failed dependency
error: Cannot build '/nix/store/0d76mk2s7d4n5bahiwq5h1449vxc8cp6-unit-home-manager-al1h3n.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cydmfhfazkvgrf7nhc87zhfq30zkwfha-unit-home-manager-al1h3n.service
error: Build failed due to failed dependency
error: Cannot build '/nix/store/8w2qr345jcspiqkjb548ahz93p0kv6p1-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iw34kj2rc283kja81bi1vzyqxwzdjd7c-system-units
error: Build failed due to failed dependency
error: Cannot build '/nix/store/5v0dlgz38xkh7ckax96m5a06fck3wv0l-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ffcqd0chiwv5swcvlzcjcvidgn5ymmii-etc
error: Build failed due to failed dependency
error: Cannot build '/nix/store/c1asyh0b972n1l4ivdxz7rlnzbcmcx9q-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dppzaknkwabrw9cbi09bm8417hvh333h-activate
error: Cannot build '/nix/store/vz5rfjdvy7pqi21xh0w1fagf18x3y3gq-nixos-system-MolniPC-26.05.20260523.64c08a7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5gsc3vcz0c3d88wl1cjlqybyrd6y0wyi-nixos-system-MolniPC-26.05.20260523.64c08a7
error: Build failed due to failed dependency
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos/molnixos#nixosConfigurations."main".config.system.build.toplevel' --no-link --impure' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-cachyos, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers

---
@huantianad
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525126
