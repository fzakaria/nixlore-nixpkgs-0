From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: migrate fetchPnpmDeps from fetcherVersion = 1 to fetcherVersion = 3 (part 3)
Date: Thu, 26 Feb 2026 18:26:35 +0000
Message-ID: <494401.c3968421984@nixpkgs.nixlore.dev>
In-Reply-To: <494401@nixpkgs.nixlore.dev>
References: <494401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494401#issuecomment-3968421984
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494401`
Commit: [`22a1ffb504cc9116221ef4ea842e19cc1f6c24fb`](https://github.com/NixOS/nixpkgs/commit/22a1ffb504cc9116221ef4ea842e19cc1f6c24fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22a1ffb504cc9116221ef4ea842e19cc1f6c24fb..pull/494401/head))
Merge: [`d8215d38f0fcc4201b1234f2169ba6a61c828bc6`](https://github.com/NixOS/nixpkgs/commit/d8215d38f0fcc4201b1234f2169ba6a61c828bc6)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22453315164

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- documenso
- quantframe

  :white_check_mark: 18 packages built:

- ghostfolio
- linkwarden
- overlayed
- parca
- pgrok
- pgrok.server
- piped
- porn-vault
- prisma_6
- rmfakecloud
- rquickshare
- rsshub
- siyuan
- slimevr
- stylelint-lsp
- synchrony
- syncyomi
- tabby-agent

---

Error logs: `x86_64-linux`

documenso
<pre>Validating consistency between /build/source/package-lock.json and /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps
Installing dependencies
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;auto-install-peers&quot;. This will stop working in the next major version of npm.
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/ajv failed: cache mode is &#x27;only-if-cached&#x27; but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

quantframe
<pre>node_modules/.pnpm/node_modules/.bin/jsesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/rimraf: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
Finished pnpmConfigHook
configurePhase completed in 56 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.6.2) : @tauri-apps/api (v2.0.0)
tauri-plugin-http (v2.4.4) : @tauri-apps/plugin-http (v2.2.0)
tauri-plugin-fs (v2.3.0) : @tauri-apps/plugin-fs (v2.2.0)</pre>
