From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.11 -> 1.3.13
Date: Sat, 11 Apr 2026 03:33:40 +0000
Message-ID: <508770.c4228081435@nixpkgs.nixlore.dev>
In-Reply-To: <508770@nixpkgs.nixlore.dev>
References: <508770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508770#issuecomment-4228081435
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508770`
Commit: [`91cfbb32c723b3fee04b994a119fb15f5f8d8878`](https://github.com/NixOS/nixpkgs/commit/91cfbb32c723b3fee04b994a119fb15f5f8d8878) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91cfbb32c723b3fee04b994a119fb15f5f8d8878..pull/508770/head))
Merge: [`bc9a476922184b2326daa224dc91c99e82d37490`](https://github.com/NixOS/nixpkgs/commit/bc9a476922184b2326daa224dc91c99e82d37490)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/24266858081

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- filen-cli
- gitlab-duo
- opencode
- opencode-desktop
- swagger-typescript-api

  :white_check_mark: 12 packages built:

- atuin-desktop
- balatro-mod-manager
- bun
- convertx
- duplicati
- equibop
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- surrealist
- windmill

---

Error logs: `x86_64-linux`

filen-cli
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
[1039ms]  minify  -8.77 MB (estimate)
 [330ms]  bundle  1971 modules
[2.129s] compile  dist/filen
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/1wi7mjfg9rr4zqmi0zld1zpbm9ds8v7i-filen-cli-0.0.36
shrinking /nix/store/1wi7mjfg9rr4zqmi0zld1zpbm9ds8v7i-filen-cli-0.0.36/bin/.filen-wrapped
checking for references to /build/ in /nix/store/1wi7mjfg9rr4zqmi0zld1zpbm9ds8v7i-filen-cli-0.0.36...
patching script interpreter paths in /nix/store/1wi7mjfg9rr4zqmi0zld1zpbm9ds8v7i-filen-cli-0.0.36
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.36 in the output of the command /build/source/filen-version --version
{{storeDir}}/bin/filen: line 8: {{storeDir}}/bin/.filen-wrapped: cannot execute: required file not found
Did not find version 0.0.36 in the output of the command /build/source/filen-version --help
{{storeDir}}/bin/filen: line 8: {{storeDir}}/bin/.filen-wrapped: cannot execute: required file not found</pre>

gitlab-duo
<pre>===&gt; Using version from package.json: 8.67.0
===&gt; Building for target: bun-linux-x64
 [970ms]  bundle  2545 modules
[1342ms] compile  ./bin/duo-linux-x64
===&gt; Successfully built: ./bin/duo-linux-x64
===&gt; All builds completed successfully!
Finished npmBuildHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/0s0q25992a247a7l8iaan6fmzlavjcld-gitlab-duo-8.67.0
shrinking /nix/store/0s0q25992a247a7l8iaan6fmzlavjcld-gitlab-duo-8.67.0/bin/duo
checking for references to /build/ in /nix/store/0s0q25992a247a7l8iaan6fmzlavjcld-gitlab-duo-8.67.0...
patching script interpreter paths in /nix/store/0s0q25992a247a7l8iaan6fmzlavjcld-gitlab-duo-8.67.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.67.0 in the output of the command /nix/store/0s0q25992a247a7l8iaan6fmzlavjcld-gitlab-duo-8.67.0/bin/duo --version
env: &#x27;{{storeDir}}/bin/duo&#x27;: No such file or directory</pre>

opencode
<pre>dist/assets/index-7x4RsRKm.js                             1,752.81 kB │ gzip: 502.05 kB
✓ built in 1m 10s
building opencode-linux-x64
Running smoke test: dist/opencode-linux-x64/bin/opencode --version
Smoke test failed for opencode-linux-x64: 224 |   // Smoke test: only run if binary is for current platform
225 |   if (item.os === process.platform &amp;&amp; item.arch === process.arch &amp;&amp; !item.abi) {
226 |     const binaryPath = `dist/${name}/bin/opencode`
227 |     console.log(`Running smoke test: ${binaryPath} --version`)
228 |     try {
229 |       const versionOutput = await $`${binaryPath} --version`.text()
                     ^
ShellError: Failed with exit code 1
 exitCode: 1,
   stdout: &quot;&quot;,
   stderr: &quot;bun: No such file or directory: /build/source/packages/opencode/dist/opencode-linux-x64/bin/opencode\n&quot;,

      at new ShellPromise (75:16)
      at BunShell (191:35)
      at /build/source/packages/opencode/script/build.ts:229:35
</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- balatro-mod-manager
- filen-cli
- gitlab-duo
- opencode
- opencode-desktop

  :white_check_mark: 11 packages built:

- atuin-desktop
- bun
- convertx
- duplicati
- equibop
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- surrealist
- windmill

---

Error logs: `aarch64-linux`

balatro-mod-manager
<pre>  Require stack:
  - /build/source/node_modules/rollup/dist/native.js
      at Module._resolveFilename (node:internal/modules/cjs/loader:1456:15)
      at defaultResolveImpl (node:internal/modules/cjs/loader:1066:19)
      at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1071:22)
      at Module._load (node:internal/modules/cjs/loader:1242:25)
      at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
      at Module.require (node:internal/modules/cjs/loader:1556:12)
      at require (node:internal/modules/helpers:152:16)
      at requireWithFriendlyError (/build/source/node_modules/rollup/dist/native.js:46:10)
      at Object.&lt;anonymous&gt; (/build/source/node_modules/rollup/dist/native.js:73:76)
      at Module._compile (node:internal/modules/cjs/loader:1812:14) {
    code: &#x27;MODULE_NOT_FOUND&#x27;,
    requireStack: [ &#x27;/build/source/node_modules/rollup/dist/native.js&#x27; ]
  }
}

Node.js v24.14.0
error: script &quot;build&quot; exited with code 1
       Error beforeBuildCommand `bun run build` failed with exit code 1</pre>

filen-cli
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
 [858ms]  minify  -8.33 MB (estimate)
 [180ms]  bundle  1971 modules
 [892ms] compile  dist/filen
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/hqlpbx4aw0fb9syga6kwgx2lq5dh4xw5-filen-cli-0.0.36
shrinking /nix/store/hqlpbx4aw0fb9syga6kwgx2lq5dh4xw5-filen-cli-0.0.36/bin/.filen-wrapped
checking for references to /build/ in /nix/store/hqlpbx4aw0fb9syga6kwgx2lq5dh4xw5-filen-cli-0.0.36...
patching script interpreter paths in /nix/store/hqlpbx4aw0fb9syga6kwgx2lq5dh4xw5-filen-cli-0.0.36
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.36 in the output of the command /build/source/filen-version --version
{{storeDir}}/bin/filen: line 8: {{storeDir}}/bin/.filen-wrapped: cannot execute: required file not found
Did not find version 0.0.36 in the output of the command /build/source/filen-version --help
{{storeDir}}/bin/filen: line 8: {{storeDir}}/bin/.filen-wrapped: cannot execute: required file not found</pre>

gitlab-duo
<pre>===&gt; Using version from package.json: 8.67.0
===&gt; Building for target: bun-linux-arm64
 [683ms]  bundle  2545 modules
 [501ms] compile  ./bin/duo-linux-arm64
===&gt; Successfully built: ./bin/duo-linux-arm64
===&gt; All builds completed successfully!
Finished npmBuildHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/rdaljpmn21vgiazl9rn62xbw7a8r2sq6-gitlab-duo-8.67.0
shrinking /nix/store/rdaljpmn21vgiazl9rn62xbw7a8r2sq6-gitlab-duo-8.67.0/bin/duo
checking for references to /build/ in /nix/store/rdaljpmn21vgiazl9rn62xbw7a8r2sq6-gitlab-duo-8.67.0...
patching script interpreter paths in /nix/store/rdaljpmn21vgiazl9rn62xbw7a8r2sq6-gitlab-duo-8.67.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.67.0 in the output of the command /nix/store/rdaljpmn21vgiazl9rn62xbw7a8r2sq6-gitlab-duo-8.67.0/bin/duo --version
env: &#x27;{{storeDir}}/bin/duo&#x27;: No such file or directory</pre>

opencode
<pre>- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
building opencode-linux-arm64
Running smoke test: dist/opencode-linux-arm64/bin/opencode --version
Smoke test failed for opencode-linux-arm64: 224 |   // Smoke test: only run if binary is for current platform
225 |   if (item.os === process.platform &amp;&amp; item.arch === process.arch &amp;&amp; !item.abi) {
226 |     const binaryPath = `dist/${name}/bin/opencode`
227 |     console.log(`Running smoke test: ${binaryPath} --version`)
228 |     try {
229 |       const versionOutput = await $`${binaryPath} --version`.text()
                     ^
ShellError: Failed with exit code 1
 exitCode: 1,
   stdout: &quot;&quot;,
   stderr: &quot;bun: No such file or directory: /build/source/packages/opencode/dist/opencode-linux-arm64/bin/opencode\n&quot;,

      at new ShellPromise (75:16)
      at BunShell (191:35)
      at /build/source/packages/opencode/script/build.ts:229:35
</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- atuin-desktop
- duplicati
- filen-cli
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- atuin-desktop
- bun
- duplicati
- filen-cli
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop
