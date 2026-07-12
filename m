From: "yunusey" <yunusey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Sun, 12 Jul 2026 18:29:38 +0000
Message-ID: <530138.r4680533086@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#pullrequestreview-4680533086
X-GitHub-Login: yunusey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, I had the opportunity to look into the final state of the PR, and it looks pretty great! However, not sure if this could have anything to do with the removed tags, but I have encountered two hash mismatches when I tried to build (one for node-modules and one for the actual package).

Upon updating the hashes and building, I encountered the following error:
```
proton-drive-cli> $ bun ./scripts/build-cli.mjs
proton-drive-cli> 1 | import ky, { type AfterResponseHook, type KyInstance } from 'ky';
proton-drive-cli>                                                                 ^
proton-drive-cli> error: Could not resolve: "ky". Maybe you need to "bun install"?
proton-drive-cli>     at /build/source/incubating/account/js/src/apiClient.ts:1:61
proton-drive-cli> 
proton-drive-cli> 1 | import { HTTPError } from 'ky';
proton-drive-cli>                               ^
proton-drive-cli> error: Could not resolve: "ky". Maybe you need to "bun install"?
proton-drive-cli>     at /build/source/incubating/account/js/src/accountApi.ts:1:27
proton-drive-cli> error: script "build" exited with code 1
error: Cannot build '/nix/store/c2xgi9zp4j8vbv8ka9d8avihijyx1fl1-proton-drive-cli-0.4.6-unstable-2026-06-30.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6md0gqcp8980x95a4gjkvp470lbyrh7h-proton-drive-cli-0.4.6-unstable-2026-06-30
       Last 19 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/8y7v3gwvayca69h45p8lsd7cd0z52jmz-source
       > source root is source/cli
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > $ bun ./scripts/build-cli.mjs
       > 1 | import ky, { type AfterResponseHook, type KyInstance } from 'ky';
       >                                                                 ^
       > error: Could not resolve: "ky". Maybe you need to "bun install"?
       >     at /build/source/incubating/account/js/src/apiClient.ts:1:61
       >
       > 1 | import { HTTPError } from 'ky';
       >                               ^
       > error: Could not resolve: "ky". Maybe you need to "bun install"?
       >     at /build/source/incubating/account/js/src/accountApi.ts:1:27
       > error: script "build" exited with code 1
       For full logs, run:
         nix log /nix/store/c2xgi9zp4j8vbv8ka9d8avihijyx1fl1-proton-drive-cli-0.4.6-unstable-2026-06-30.drv
```
It appears that the CLI package also depends on [`file://../incubating/account/js`](https://github.com/ProtonDriveApps/sdk/tree/f24961619f849271a013926609b4a889bb57a877/incubating/account/js), which is why in the `configurePhase`, we should also have it available for Bun to bundle the necessary dependencies. (*AI disclosure: I used Cursor to diagnose this issue, but I verified that [CLI depends on this module](https://github.com/ProtonDriveApps/sdk/blob/f24961619f849271a013926609b4a889bb57a877/cli/package.json#L39).*)

The changes I suggest here leads to a successful build on my machine, so I wanted to share this in case it is helpful!

*I noticed that the suggestions do not render properly even though it shows which lines I am referring to. I think it could be related to [this bug](https://github.com/orgs/community/discussions/30638). I hope it is still useful. I would be happy to clarify if anything is unclear!*
