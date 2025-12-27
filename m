From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchNpmDeps may need some fixes for nodejs 24
Date: Sat, 27 Dec 2025 11:25:47 +0000
Message-ID: <474535.c3693916740@nixpkgs.nixlore.dev>
In-Reply-To: <474535@nixpkgs.nixlore.dev>
References: <474535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474535#issuecomment-3693916740
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the above: `gemini-cli` builds with `nodejs_22` and that patch fixes the warning, but not the main error.
This seems to only affect npm specifically, a yarn package like `akkoma-fe` or a pnpm package like `bash-language-server` build fine.

However that patch will cause another failure with `nodejs_22`, probably those variables need to be changed somewhere else too.
logs```console
gemini-cli> npm error code 1
gemini-cli> npm error path /build/source/node_modules/keytar
gemini-cli> npm error command failed
gemini-cli> npm error command sh -c prebuild-install || npm run build
gemini-cli> npm error > keytar@7.9.0 build
gemini-cli> npm error > node-gyp rebuild
gemini-cli> npm error prebuild-install warn install EACCES: permission denied, access '/nix/store/f809vh28jcmvl2pqq5c16dkhpcfakciv-gemini-cli-0.22.2-npm-deps'
gemini-cli> npm error gyp info it worked if it ends with ok
gemini-cli> npm error gyp info using node-gyp@11.2.0
gemini-cli> npm error gyp info using node@22.21.1 | linux | x64
gemini-cli> npm error gyp info find Python using Python version 3.13.11 found at "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3"
gemini-cli> npm error gyp http GET https://nodejs.org/download/release/v22.21.1/node-v22.21.1-headers.tar.gz
gemini-cli> npm error gyp http fetch GET https://nodejs.org/download/release/v22.21.1/node-v22.21.1-headers.tar.gz attempt 1 failed with EAI_AGAIN
gemini-cli> npm error gyp WARN install got an error, rolling back install
gemini-cli> npm error gyp ERR! configure error
gemini-cli> npm error gyp ERR! stack FetchError: request to https://nodejs.org/download/release/v22.21.1/node-v22.21.1-headers.tar.gz failed, reason: getaddrinfo EAI_AGAIN nodejs.org
gemini-cli> npm error gyp ERR! stack at ClientRequest.<anonymous> (/nix/store/h0rwbhyq01dy7yaf2aimbnrbq7p254db-nodejs-22.21.1/lib/node_modules/npm/node_modules/minipass-fetch/lib/index.js:130:14)
gemini-cli> npm error gyp ERR! stack at ClientRequest.emit (node:events:519:28)
gemini-cli> npm error gyp ERR! stack at emitErrorEvent (node:_http_client:107:11)
gemini-cli> npm error gyp ERR! stack at _destroy (node:_http_client:954:9)
gemini-cli> npm error gyp ERR! stack at onSocketNT (node:_http_client:974:5)
gemini-cli> npm error gyp ERR! stack at process.processTicksAndRejections (node:internal/process/task_queues:91:21)
gemini-cli> npm error gyp ERR! System Linux 6.18.1-zen1
gemini-cli> npm error gyp ERR! command "/nix/store/h0rwbhyq01dy7yaf2aimbnrbq7p254db-nodejs-22.21.1/bin/node" "/nix/store/h0rwbhyq01dy7yaf2aimbnrbq7p254db-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
gemini-cli> npm error gyp ERR! cwd /build/source/node_modules/keytar
gemini-cli> npm error gyp ERR! node -v v22.21.1
gemini-cli> npm error gyp ERR! node-gyp -v v11.2.0
gemini-cli> npm error gyp ERR! not ok
gemini-cli> npm error Log files were not written due to an error writing to the directory: /nix/store/f809vh28jcmvl2pqq5c16dkhpcfakciv-gemini-cli-0.22.2-npm-deps/_logs
gemini-cli> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
(I've mostly worked pnpm and not so much with npm, but I'll give this a go.)
I didn't get too far, tried to find a single npm package that caused this but it was getting tedious. Unlikley, but maybe it has something to do with upstreams using multiple package managers (there was `package-lock.json` and a `yarn.lock` in one repo, and `package-lock.json` and `pnpm-workspace.yaml` but no `pnpm-lock.yaml` in another repo). Architecture specific npm packages like `@esbuild/linux-x64`, `@esbuild/darwin-arm64` or optional dependencies could be related.
