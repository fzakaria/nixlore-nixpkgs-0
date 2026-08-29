From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.19.0 -> 24.20.0
Date: Sat, 29 Aug 2026 15:16:03 +0000
Message-ID: <556747.c5463191840@nixpkgs.nixlore.dev>
In-Reply-To: <556747@nixpkgs.nixlore.dev>
References: <556747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556747#issuecomment-5463191840
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says it fails the build of `nodejs-slim` in` staging` as:

```
$ nix build -L github:NixOS/nixpkgs/staging#nodejs-slim
nodejs-slim> structuredAttrs is enabled
nodejs-slim> Running phase: unpackPhase
nodejs-slim> unpacking source archive /nix/store/qz44y01vb6jj9rgijdpxk597p7b03045-node-v24.20.0.tar.xz
nodejs-slim> source root is node-v24.20.0
nodejs-slim> setting SOURCE_DATE_EPOCH to timestamp 1787734054 of file "node-v24.20.0/vcbuild.bat"
nodejs-slim> Running phase: patchPhase
nodejs-slim> applying patch /nix/store/j4p9lc7z8hi4g40cpqpj3qxb9a7bvanp-configure-armv6-vfpv2.patch
nodejs-slim> patching file configure.py
nodejs-slim> Hunk #1 succeeded at 49 with fuzz 1 (offset -1 lines).
nodejs-slim> applying patch /nix/store/igz0qnjkvwi4f2mn7i13h3ndxl9n5ryi-node-npm-build-npm-package-logic.patch
nodejs-slim> patching file deps/npm/node_modules/@npmcli/run-script/lib/set-path.js
nodejs-slim> Hunk #1 succeeded at 13 with fuzz 2 (offset 1 line).
nodejs-slim> Hunk #2 succeeded at 37 (offset 8 lines).
nodejs-slim> patching file deps/npm/node_modules/pacote/lib/git.js
nodejs-slim> Hunk #1 succeeded at 186 (offset -2 lines).
nodejs-slim> patching file deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js
nodejs-slim> Hunk #1 succeeded at 802 (offset 62 lines).
nodejs-slim> patching file deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js
nodejs-slim> Hunk #1 succeeded at 121 with fuzz 1 (offset -26 lines).
nodejs-slim> applying patch /nix/store/57n0csr7hpdd0y91ljxpiwlfw7fsx3kl-use-correct-env-in-tests.patch
nodejs-slim> patching file test/parallel/test-child-process-default-options.js
nodejs-slim> patching file test/parallel/test-child-process-env.js
nodejs-slim> patching file test/parallel/test-child-process-exec-env.js
nodejs-slim> applying patch /nix/store/p2mhv95s89kaqmdynhz6y6asalf8y4dh-bin-sh-node-run-v22.patch
nodejs-slim> patching file test/fixtures/run-script/node_modules/.bin/positional-args
nodejs-slim> Hunk #1 succeeded at 1 with fuzz 1.
nodejs-slim> applying patch /nix/store/3za8p3x3hjfr1a9b1lc3z4aapp9sm2ja-use-nix-codesign.patch
nodejs-slim> patching file test/parallel/test-macos-app-sandbox.js
nodejs-slim> applying patch /nix/store/hqd75b5c82mlysy8wsrabhl0gl4np295-eb1a49b0aec9e05cbb59f093d38f0a92818b7de1.patch?full_index=1
nodejs-slim> patching file benchmark/url/legacy-url-get-prop.js
nodejs-slim> Reversed (or previously applied) patch detected!  Assume -R? [n]
nodejs-slim> Apply anyway? [n]
nodejs-slim> Skipping patch.
nodejs-slim> 1 out of 1 hunk ignored -- saving rejects to file benchmark/url/legacy-url-get-prop.js.rej
nodejs-slim> patching file benchmark/url/legacy-url-parse.js
nodejs-slim> Reversed (or previously applied) patch detected!  Assume -R? [n]
nodejs-slim> Apply anyway? [n]
nodejs-slim> Skipping patch.
nodejs-slim> 1 out of 1 hunk ignored -- saving rejects to file benchmark/url/legacy-url-parse.js.rej
nodejs-slim> patching file benchmark/url/legacy-vs-whatwg-url-serialize.js
nodejs-slim> Reversed (or previously applied) patch detected!  Assume -R? [n]
nodejs-slim> Apply anyway? [n]
nodejs-slim> Skipping patch.
nodejs-slim> 1 out of 1 hunk ignored -- saving rejects to file benchmark/url/legacy-vs-whatwg-url-serialize.js.rej
nodejs-slim> patching file benchmark/url/whatwg-url-get-prop.js
nodejs-slim> Reversed (or previously applied) patch detected!  Assume -R? [n]
nodejs-slim> Apply anyway? [n]
nodejs-slim> Skipping patch.
nodejs-slim> 1 out of 1 hunk ignored -- saving rejects to file benchmark/url/whatwg-url-get-prop.js.rej
nodejs-slim> patching file benchmark/url/whatwg-url-parse.js
nodejs-slim> Reversed (or previously applied) patch detected!  Assume -R? [n]
nodejs-slim> Apply anyway? [n]
nodejs-slim> Skipping patch.
nodejs-slim> 1 out of 1 hunk ignored -- saving rejects to file benchmark/url/whatwg-url-parse.js.rej
nodejs-slim> patching file benchmark/url/whatwg-url-properties.js
nodejs-slim> Reversed (or previously applied) patch detected!  Assume -R? [n]
nodejs-slim> Apply anyway? [n]
nodejs-slim> Skipping patch.
nodejs-slim> 1 out of 1 hunk ignored -- saving rejects to file benchmark/url/whatwg-url-properties.js.rej
error: Cannot build '/nix/store/6v1nkb9p8nk8mrz0ar3q5jb9r2lnn078-nodejs-slim-24.20.0.drv'.
```
