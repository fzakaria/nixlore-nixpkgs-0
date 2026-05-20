From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: 6.3.1-Mavy -> 7.0.1
Date: Wed, 20 May 2026 23:25:42 +0000
Message-ID: <518535.r4332885473@nixpkgs.nixlore.dev>
In-Reply-To: <518535@nixpkgs.nixlore.dev>
References: <518535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518535#pullrequestreview-4332885473
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested using overrides:
```nix
     (prev.tidal-hifi.overrideAttrs (prevAttrs: rec {
        version = "7.0.1";
        src = final.fetchFromGitHub {
          owner = "Mastermindzh";
          repo = "tidal-hifi";
          tag = version;
          hash = "sha256-6RKGSXWe3YP52bv03kEX60RLE+WRBEsou6yHLZGEVPs=";
        };
        npmDepsHash = "sha256-8uDzikiVGLjhpba6HpSHcvlNghRtmugqjazoAYP1M98=";
        npmDeps = final.fetchNpmDeps {
          inherit src;
          hash = npmDepsHash;
          forceGitDeps = true;
          makeCacheWritable = true;
        };
      })).override
        {
          castlabs-electron = prev.tidal-hifi.passthru.castlabs-electron.overrideAttrs (prevAttrs: rec {
            version = "41.5.0";
            urls = [ "https://github.com/castlabs/electron-releases/releases/download/v${version}+wvcus/electron-v${version}+wvcus-linux-x64.zip" ];
            hash = "sha256-LjM80c48AzEwoU8h07qUELTV5jjQeApanaoPZ/szdag=";
          });
        }
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
