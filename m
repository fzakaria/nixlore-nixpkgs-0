From: "criticalbugbounty" <criticalbugbounty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_opencode_1.18.30_=E2=86=92_1.18.31?=
Date: Thu, 17 Sep 2026 22:50:50 +0000
Message-ID: <564106.c5722265960@nixpkgs.nixlore.dev>
In-Reply-To: <564106@nixpkgs.nixlore.dev>
References: <564106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564106#issuecomment-5722265960
X-GitHub-Login: criticalbugbounty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quick overlay:
```
nixpkgs.overlays = [
    ( self: super:    {
      opencode = super.opencode.overrideAttrs ( old: rec {
        version = "1.18.31";
        src =  pkgs.fetchFromGitHub rec {
                 owner = "anomalyco";
                 repo = "opencode";
                 tag = "v1.18.31";
                 hash = "sha256-Q0DYH5GHQGZ6ICyMR5rWq86DvfWpQERGZeLYTJb7cj0=";
        };
        node_modules = pkgs.stdenvNoCC.mkDerivation {
          pname = "opencode-node_modules";
          inherit version src;

          impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
            "GIT_PROXY_COMMAND"
            "SOCKS_SERVER"
          ];

          nativeBuildInputs = with pkgs; [
            bun
            writableTmpDirAsHomeHook
          ];

          dontConfigure = true;

          buildPhase = ''
            runHook preBuild

            export BUN_INSTALL_CACHE_DIR=$(mktemp -d)

            bun install \
              --cpu="*" \
              --filter=./packages/opencode \
              --force \
              --frozen-lockfile \
              --ignore-scripts \
              --no-progress \
              --os="*" \
              --production

            bun run ./nix/scripts/canonicalize-node-modules.ts
            bun run ./nix/scripts/normalize-bun-binaries.ts

            runHook postBuild
          '';

          installPhase = ''
            runHook preInstall

            mkdir -p $out
            find . -type d -name node_modules -exec cp -R --parents {} $out \;

            runHook postInstall
          '';
# 
#           # NOTE: Required else we get errors that our fixed-output derivation references store paths
#           dontFixup = true;
# 
          outputHash = "sha256-lk/fLbc+mU27slF3kuKwR5MYdoyKCA6lDeetOHyfP80=";
          outputHashAlgo = "sha256";
          outputHashMode = "recursive";
        };
      });
    } )
    
  ];



```
