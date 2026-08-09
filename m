From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpmBuildHook: Unreadable logs when building across multiple workspaces
Date: Sun, 09 Aug 2026 12:16:31 +0000
Message-ID: <550764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550764
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using `pnpmBuildHook` while `pnpmWorkspaces` is set to a specifier that resolves to multiple workspaces, pnpm will print the logs of the build scripts for these workspaces "in parallel", which apparently doesn't work well with `nix-build` and causes no logs from the build scripts to be shown at all:

```
Executing pnpmBuildHook

Running
pnpm run --filter=svelte-check... build 

Scope: 4 of 7 workspace projects
packages/load-config build$ 
└─ Running...
packages/svelte2tsx build$ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
└─ Done in 331ms
│ 
└─ Running...
│ 
└─ Running...
└─ Done in 1s
packages/language-server build$ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
└─ Done in 2.1s
packages/svelte-check build$ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
│ 
└─ Running...
[1 lines collapsed]
│ 
└─ Running...
23456789[10 lines collapsed]
12345678920123456789301234567894012345└─ Done in 12.3s
Finished pnpmBuildHook
```

### Steps to reproduce

(`svelte-check` is just one example where this would happen. The issue should apply to most packages with multiple `pnpmWorkspaces`.)

1. Apply the following diff to the package `svelte-check`:

```diff
diff --git a/pkgs/by-name/sv/svelte-check/package.nix b/pkgs/by-name/sv/svelte-check/package.nix
index e7f8db77482c..5d0575d9b651 100644
--- a/pkgs/by-name/sv/svelte-check/package.nix
+++ b/pkgs/by-name/sv/svelte-check/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
+  pnpmBuildHook,
   pnpmConfigHook,
   pnpm_10,
   nodejs,
@@ -39,19 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     nodejs
+    pnpmBuildHook
     pnpmConfigHook
     pnpm
     makeBinaryWrapper
   ];
 
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm run --filter=svelte-check... build
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 

```

2. Observe the logs pasted earlier for the `pnpmBuildHook` section.

### Expected behaviour

Logs are not hidden away, e.g. by ensuring that `--stream` is passed to `pnpm run`:

```
Executing pnpmBuildHook

Running
pnpm --stream run --filter=svelte-check... build 

Scope: 4 of 7 workspace projects
packages/svelte2tsx build$ rollup -c
packages/load-config build$ tsc
packages/svelte2tsx build: 
packages/svelte2tsx build: src/index.ts → index.js, index.mjs...
packages/load-config build: Done
packages/svelte2tsx build: (!) Plugin typescript: @rollup/plugin-typescript: Rollup 'sourcemap' option must be set to generate source maps.
packages/svelte2tsx build: created index.js, index.mjs in 852ms
packages/svelte2tsx build: Done
packages/language-server build$ pnpm --filter @sveltejs/load-config build && tsc
packages/language-server build: ../load-config build$ tsc
packages/language-server build: ../load-config build: Done
packages/language-server build: Done
packages/svelte-check build$ cd ../load-config && pnpm build && cd ../svelte2tsx && pnpm build && cd ../language-server && pnpm build && cd ../svelte-check && rollup -c && pnpm test:sanity
...
```

Unfortunately, adding `--stream` to `pnpmFlags` doesn't work because `pnpmFlags` is added to `pnpmBuildFlags` and `pnpmBuildFlags` are passed as arguments at the end of the `pnpm run` invocation, which causes `--stream` to be passed to the build script instead of pnpm.

Maybe we should consider passing `pnpmFlags` right after `pnpm` or `pnpm run` in the `pnpm run` invocation?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

A workaround is to set `env.CI = "1"`, but that also strips away the color in logs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.41, NixOS, 26.05 (Yarara), 26.05.20260803.531670d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/z1a3fald7xg6h2bdijis1j7viwybvmqb-source`

(Note: The described behavior was tested on nixpkgs rev 6d2c43d6d44ac102642231913e62272193393c98.)

### Notify maintainers

There's no `meta.maintainers` entry. The most recent changes were made by @RossSmyth.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550764
