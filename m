From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: v0.9.5 fails to build
Date: Sat, 23 May 2026 10:37:01 +0000
Message-ID: <523304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523304
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to build open-webui with nixpkgs at revision f83fc3c307e74bc5fd5adb7eb6b8b13ffd2a36e1

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Search for "open-webui" returns 500 Internal Server Error in Hydra

### Relevant log output
```console
error: Cannot build '/nix/store/msp2d5n9br10fsca3v1vbws8mb57cixz-open-webui-frontend-0.9.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/sd56wdn35bir2j2bhn9avpw1mb3zsj7k-open-webui-frontend-0.9.5
       Last 25 log lines:
       > 847:       </div>
       > ✓ 1379 modules transformed.
       > x Build failed in 45.30s
       > error during build:
       > [vite]: Rollup failed to resolve import "@internationalized/date" from "/build/source/node_modules/bits-ui/dist/internal/date-time/calendar-helpers.svelte.js".
       > This is most likely unintended because it can break your application at runtime.
       > If you do want to externalize this module explicitly add it to
       > `build.rollupOptions.external`
       >     at viteWarn (file:///build/source/node_modules/vite/dist/node/chunks/dep-BK3b2jBa.js:65855:17)
       >     at onwarn (file:///build/source/node_modules/@sveltejs/kit/src/exports/vite/index.js:963:10)
       >     at onRollupWarning (file:///build/source/node_modules/vite/dist/node/chunks/dep-BK3b2jBa.js:65885:5)
       >     at onwarn (file:///build/source/node_modules/vite/dist/node/chunks/dep-BK3b2jBa.js:65550:7)
       >     at file:///build/source/node_modules/rollup/dist/es/shared/node-entry.js:20995:13
       >     at Object.logger [as onLog] (file:///build/source/node_modules/rollup/dist/es/shared/node-entry.js:22968:9)
       >     at ModuleLoader.handleInvalidResolvedId (file:///build/source/node_modules/rollup/dist/es/shared/node-entry.js:21712:26)
       >     at file:///build/source/node_modules/rollup/dist/es/shared/node-entry.js:21670:26
       >
       > ERROR: `npm run build [...]` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (build) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run:
         nix log /nix/store/msp2d5n9br10fsca3v1vbws8mb57cixz-open-webui-frontend-0.9.5.drv
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source`
```
### Notify maintainers

@shivaraj-bh @codgician

---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523304
