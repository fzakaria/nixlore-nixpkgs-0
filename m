From: "Th0ught09" <Th0ught09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: opencode 0.15.8 -> 0.15.10
Date: Tue, 21 Oct 2025 09:31:45 +0000
Message-ID: <454111.c3425632952@nixpkgs.nixlore.dev>
In-Reply-To: <454111@nixpkgs.nixlore.dev>
References: <454111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454111#issuecomment-3425632952
X-GitHub-Login: Th0ught09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made an attempt but stuck with this error
```
1 | import { AgentSideConnection, ndJsonStream } from "@zed-industries/agent-client-protocol"
                                                      ^
error: Could not resolve: "@zed-industries/agent-client-protocol". Maybe you need to "bun install"?
    at /build/source/packages/opencode/src/acp/server.ts:1:51
error: builder for '/nix/store/xrr5cdny31vw9k2d7pjkrv4xbwfcg80c-opencode-0.15.10.drv' failed with exit code 1;
       last 13 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/pl4xs75g7axbwf4h6sjy28ib0n5fbzxp-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/3c7g4fhn28i7xpgvqxkvrj9lhisn3axn-local-models-dev.patch
       > patching file packages/opencode/src/provider/models-macro.ts
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > 1 | import { AgentSideConnection, ndJsonStream } from "@zed-industries/agent-client-protocol"
       >                                                       ^
       > error: Could not resolve: "@zed-industries/agent-client-protocol". Maybe you need to "bun install"?
       >     at /build/source/packages/opencode/src/acp/server.ts:1:51
       For full logs, run:
         nix log /nix/store/xrr5cdny31vw9k2d7pjkrv4xbwfcg80c-opencode-0.15.10.drv
```
It seems node builds bun perfectly fine so why does bun not find it?
Fairly new so help would be appreciated :)
Derivation I ended up with
```nix
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "opencode";
  version = "0.15.10";
  src = fetchFromGitHub {
    owner = "sst";
    repo = "opencode";
    tag = "v${finalAttrs.version}";
    hash = "sha256-aP0CLHfuF21GXIvBTgs8RWpcCXOwy1oPW2P8jEU/4u4=";
  };
...
```
