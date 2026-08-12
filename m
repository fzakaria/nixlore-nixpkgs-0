From: "cootshk" <cootshk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 130 -> 131
Date: Wed, 12 Aug 2026 03:42:23 +0000
Message-ID: <551685.c5262009209@nixpkgs.nixlore.dev>
In-Reply-To: <551685@nixpkgs.nixlore.dev>
References: <551685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551685#issuecomment-5262009209
X-GitHub-Login: cootshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551685`
Commit: `abbb49e258b2383d3d2d42d4149654fa7268f052`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ente-desktop
- ente-web
- tuliprox

  :white_check_mark: 52 packages built:

- binaryen
- emscripten
- extism-js
- faust (faust2)
- faust-benchmark-tools
- faust-physicalmodeling
- faust2alqt
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faust2sndfile
- faustlive
- fluffychat-web
- go-away
- graphite
- idmail
- immich
- ironcalc
- kapitonov-plugins-pack
- lldap
- lldap-cli
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- moospace
- ocamlPackages.wasm_of_ocaml-compiler
- ocamlPackages_latest.wasm_of_ocaml-compiler
- open-music-kontrollers.mephisto
- pagefind
- python313Packages.rerun-sdk
- python314Packages.rerun-sdk
- rauthy
- rerun
- stalwart-webadmin
- tambura
- teleport (teleport_18)
- teleport_17
- tinygo
- tpsecore
- vlang

---

Error logs: `x86_64-linux`

ente-desktop
<pre>[Error: EMFILE: too many open files, open &#x27;/build/source/web/node_modules/@hugeicons/core-free-icons/dist/esm/SwipeUp06Icon.js&#x27;] {
  errno: -24,
  code: &#x27;EMFILE&#x27;,
  syscall: &#x27;open&#x27;,
  path: &#x27;/build/source/web/node_modules/@hugeicons/core-free-icons/dist/esm/SwipeUp06Icon.js&#x27;
}
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed.
Exit code: 1
Command: /nix/store/jy3vlmdzmyjpb37r6r2n24lc3zarhjz3-nodejs-slim-24.18.1/bin/node
Arguments: /nix/store/kcv7x69palz6x8ls6i1m6x15nvmk0pwq-yarn-1.22.22/libexec/yarn/lib/cli.js next build
Directory: /build/source/web/apps/photos
Output:

info Visit https://yarnpkg.com/en/docs/cli/workspace for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

ente-web
<pre>  code: &#x27;EMFILE&#x27;,
  syscall: &#x27;open&#x27;,
  path: &#x27;/build/source/web/node_modules/@hugeicons/core-free-icons/dist/esm/SquareArrowLeft03Icon.js&#x27;
}
unhandledRejection Error: EMFILE: too many open files, open &#x27;/build/source/web/node_modules/@hugeicons/core-free-icons/dist/esm/SquareArrowLeft03Icon.js&#x27;
    at ignore-listed frames {
  errno: -24,
  code: &#x27;EMFILE&#x27;,
  syscall: &#x27;open&#x27;,
  path: &#x27;/build/source/web/node_modules/@hugeicons/core-free-icons/dist/esm/SquareArrowLeft03Icon.js&#x27;
}

ERROR: `npm run build:photos [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build:photos) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 1m 33s
[parse exception: duplicate export name (at 0:23517)]
Fatal: error parsing wasm (try --debug for more info)
2026-08-12T02:56:24.861872Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/kr6s7hyg04jfpm6m7ksr2armjkys059n-binaryen-131/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-94ccecb5f30e7fad_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-08-12T02:56:24.862003Z ERROR error from build pipeline</pre>
