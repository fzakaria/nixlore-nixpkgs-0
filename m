From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cross-seed: core-dump
Date: Mon, 17 Aug 2026 20:00:22 +0000
Message-ID: <553680.c5319594681@nixpkgs.nixlore.dev>
In-Reply-To: <553680@nixpkgs.nixlore.dev>
References: <553680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553680#issuecomment-5319594681
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it locally with:
```nix
      package = pkgs.cross-seed.override {
        buildNpmPackage = pkgs.buildNpmPackage.override { nodejs = pkgs.nodejs_22; };
      };
```
Issue seems to be something to do with that better-sqlite3 version. Most likely fixed in the upcoming cross-seed v7 since they remove the dependency entirely.
