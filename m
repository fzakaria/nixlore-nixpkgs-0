From: "anispwyn" <anispwyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs-slim_26.x86_64-linux
Date: Fri, 18 Sep 2026 14:57:50 +0000
Message-ID: <564449.c5731846836@nixpkgs.nixlore.dev>
In-Reply-To: <564449@nixpkgs.nixlore.dev>
References: <564449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564449#issuecomment-5731846836
X-GitHub-Login: anispwyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds fine on my side
```
anisp@cutie ~/nixos> ./result/bin/node --version
v27.0.0-pre
anisp@cutie ~/nixos> nix build --impure --expr '
                       let
                         pkgs = (builtins.getFlake (toString ./.)).inputs.nixpkgs.legacyPackages.${builtins.currentSystem};
                       in pkgs.nodejs-slim_latest.overrideAttrs {
                         src = pkgs.fetchFromGitHub {
                           owner = "aduh95";
                           repo = "node";
                           rev = "0fa81a4588834c4563997b0d0e9f29e878f67dd0";
                           hash = "sha256-L1GJWGz1PyBYU01Di0/5Qy5rw/8a2sCvVZ56zynzXh8=";
                         };
                       }
                     '
```
