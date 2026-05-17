From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: skip tests failing on Darwin
Date: Sun, 17 May 2026 11:07:31 +0000
Message-ID: <520558.c4470381203@nixpkgs.nixlore.dev>
In-Reply-To: <520558@nixpkgs.nixlore.dev>
References: <520558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520558#issuecomment-4470381203
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, on x86_64-darwin we now had
```
Failed tests:
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /nix/var/nix/builds/nix-24017-3540902118/node-v24.15.0/test/parallel/test-worker-internal-modules.mjs
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /nix/var/nix/builds/nix-24017-3540902118/node-v24.15.0/test/test-runner/test-run-watch-cwd-isolation-none.mjs
out/Release/node /nix/var/nix/builds/nix-24017-3540902118/node-v24.15.0/test/sequential/test-watch-mode-restart-esm-loading-error.mjs
```
but those [went away](https://hydra.nixos.org/build/329088229#tabs-buildsteps) on restart.  So maybe it will be OK.  Also note that we're dropping x86_64-darwin globally on unstable in a couple weeks, though it will remain on 26.05 stable.
