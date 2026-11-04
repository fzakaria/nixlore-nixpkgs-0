From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: zerobyte
Date: Wed, 04 Nov 2026 18:14:41 +0000
Message-ID: <583268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583268
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

31e42a378942f2fc1988b2114c0c727ed18761b1

### Introduction

Building **zerobyte** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A zerobyte && nix-build '<nixpkgs>' -A zerobyte --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#zerobyte && nix build nixpkgs#zerobyte --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A zerobyte)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#zerobyte)
```
### Diffoscope log
```console
--- /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2
+++ /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2.check
│   --- /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2/lib
├── +++ /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2.check/lib
│ │   --- /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2/lib/zerobyte
│ ├── +++ /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2.check/lib/zerobyte
│ │ │   --- /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2/lib/zerobyte/.output
│ │ ├── +++ /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2.check/lib/zerobyte/.output
│ │ │ │   --- /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2/lib/zerobyte/.output/nitro.json
│ │ │ ├── +++ /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2.check/lib/zerobyte/.output/nitro.json
│ │ │ │ ├── Pretty-printed
│ │ │ │ │┄ Similarity: 0.9375%
│ │ │ │ │┄ Differences: {"'date'": "'2026-11-02T20:16:44.378Z'"}
│ │ │ │ │ @@ -1,13 +1,13 @@
│ │ │ │ │  {
│ │ │ │ │      "commands": {
│ │ │ │ │          "preview": "bun run ./server/index.mjs"
│ │ │ │ │      },
│ │ │ │ │      "config": {},
│ │ │ │ │ +    "date": "2026-11-04T18:02:58.270Z",
│ │ │ │ │ -    "date": "2026-11-02T20:16:44.378Z",
│ │ │ │ │      "framework": {
│ │ │ │ │          "name": "nitro",
│ │ │ │ │          "version": "3.0.260903-beta"
│ │ │ │ │      },
│ │ │ │ │      "preset": "bun",
│ │ │ │ │      "publicDir": "public",
│ │ │ │ │      "serverEntry": "server/index.mjs",
│ │ │ │   --- /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2/lib/zerobyte/.output/server
│ │ │ ├── +++ /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2.check/lib/zerobyte/.output/server
│ │ │ │ │   --- /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2/lib/zerobyte/.output/server/index.mjs
│ │ │ │ ├── +++ /nix/store/g9d1nya1rffqhbpwhmawc9c1y0z10263-zerobyte-0.43.2.check/lib/zerobyte/.output/server/index.mjs
│ │ │ │ │ @@ -9,1513 +9,1513 @@
│ │ │ │ │  import { fileURLToPath } from "node:url";
│ │ │ │ │  import { dirname, resolve } from "node:path";
│ │ │ │ │  //#region #nitro/virtual/public-assets-data
│ │ │ │ │  var public_assets_data_default = {
│ │ │ │ │  	"/robots.txt": {
│ │ │ │ │  		"type": "text/plain; charset=utf-8",
│ │ │ │ │  		"etag": "\"1a-Y2V8u31whsVrDNTlxpmbtoNmSGg\"",
│ │ │ │ │ -		"mtime": "2026-11-02T20:16:41.481Z",
│ │ │ │ │ +		"mtime": "2026-11-04T18:02:56.342Z",
│ │ │ │ │  		"size": 26,
│ │ │ │ │  		"path": "../public/robots.txt"
│ │ │ │ │  	},
│ │ │ │ │ -	"/licenses/google-sans-code.txt": {
│ │ │ │ │ -		"type": "text/plain; charset=utf-8",
│ │ │ │ │ -		"etag": "\"11ae-8dsJjsNJfMy96RzBLvOhmtlz3rw\"",
│ │ │ │ │ -		"mtime": "2026-11-02T20:16:41.480Z",
│ │ │ │ │ -		"size": 4526,
│ │ │ │ │ -		"path": "../public/licenses/google-sans-code.txt"
│ │ │ │ │ -	},
│ │ │ │ │  	"/assets/ClientOnly-BYil8WhF.js": {
│ │ │ │ │  		"type": "text/javascript; charset=utf-8",
│ │ │ │ │  		"etag": "\"12a-nJs4ZGO28sOrDSL23bQcgHrN5Rk\"",
│ │ │ │ │ -		"mtime": "2026-11-02T20:16:39.943Z",
│ │ │ │ │ +		"mtime": "2026-11-04T18:02:54.336Z",
│ │ │ │ │  		"size": 298,
│ │ │ │ │  		"path": "../public/assets/ClientOnly-BYil8WhF.js"
│ │ │ │ │  	},
│ │ │ │ │  	"/assets/Match-gxDxgojl.js": {
│ │ │ │ │  		"type": "text/javascript; charset=utf-8",
│ │ │ │ │  		"etag": "\"11a3-NXUGE0jTA/lwYYK6+IFfOOHz3DU\"",
│ │ │ │ │ -		"mtime": "2026-11-02T20:16:39.943Z",
│ │ │ │ │ +		"mtime": "2026-11-04T18:02:54.336Z",
│ │ │ │ │  		"size": 4515,
│ │ │ │ │  		"path": "../public/assets/Match-gxDxgojl.js"
│ │ │ │ │  	},
│ │ │ │ │  	"/assets/_backupId-CPVnV7mO.js": {
│ │ │ │ │  		"type": "text/javascript; charset=utf-8",
│ │ │ │ │  		"etag": "\"f398-Ws4MROFWDX5kdxs5RXmFUx6ewXI\"",
│ │ │ │ │ -		"mtime": "2026-11-02T20:16:39.943Z",
│ │ │ │ │ +		"mtime": "2026-11-04T18:02:54.337Z",
│ │ │ │ │  		"size": 62360,
│ │ │ │ │  		"path": "../public/assets/_backupId-CPVnV7mO.js"
│ │ │ │ │  	},

[...] similar stuff cut for size limits

│ │ │ │ │ -	"/images/favicon/favicon-96x96.png": {
│ │ │ │ │ +	"/images/favicon/web-app-manifest-192x192.png": {
│ │ │ │ │  		"type": "image/png",
│ │ │ │ │ -		"etag": "\"c3f-akSB1/Fo5AHnhgGPA/EVlBRWLMo\"",
│ │ │ │ │ -		"mtime": "2026-11-02T20:16:41.480Z",
│ │ │ │ │ -		"size": 3135,
│ │ │ │ │ -		"path": "../public/images/favicon/favicon-96x96.png"
│ │ │ │ │ +		"etag": "\"1914-5ujlfGqwY0fw63Qk575jeDKuAoo\"",
│ │ │ │ │ +		"mtime": "2026-11-04T18:02:56.342Z",
│ │ │ │ │ +		"size": 6420,
│ │ │ │ │ +		"path": "../public/images/favicon/web-app-manifest-192x192.png"
│ │ │ │ │  	},
│ │ │ │ │  	"/images/favicon/web-app-manifest-512x512.png": {
│ │ │ │ │  		"type": "image/png",
│ │ │ │ │  		"etag": "\"6f7b-5mTn8G2avPrYDKt0K5VPWWYUyt4\"",
│ │ │ │ │ -		"mtime": "2026-11-02T20:16:41.481Z",
│ │ │ │ │ +		"mtime": "2026-11-04T18:02:56.342Z",
│ │ │ │ │  		"size": 28539,
│ │ │ │ │  		"path": "../public/images/favicon/web-app-manifest-512x512.png"
│ │ │ │ │  	}
│ │ │ │ │  };
│ │ │ │ │  //#endregion
│ │ │ │ │  //#region #nitro/virtual/public-assets-node
│ │ │ │ │  function readAsset(id) {
```
### Notify maintainers

@pbek

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583268
