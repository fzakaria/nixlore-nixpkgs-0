From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminusdb: init
Date: Mon, 16 Feb 2026 09:53:11 +0000
Message-ID: <483680.c3907492944@nixpkgs.nixlore.dev>
In-Reply-To: <483680@nixpkgs.nixlore.dev>
References: <483680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483680#issuecomment-3907492944
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bump...

Bumps are cheap, show me the review 😉. (This is a fairly big PR and Nixpkgs is run by volunteers.) If you want to try it out now, pre-review, and you're using flakes, you can add my fork and branch to your flake inputs with:
```nix
# flake.nix
{
  inputs = {
    nixpkgs-terminusdb.url = "github:daniel-fahey/nixpkgs/modules/terminusdb";
  };
  # ...
}
```
and (I'm using a flake-parts module) for it with e.g.
```nix
# modules/nixos/terminusdb.nix
{ inputs, ... }:
{
  flake.modules.nixos.terminusdb = {
    imports = [ "${inputs.nixpkgs-terminusdb}/nixos/modules/services/databases/terminusdb.nix" ];
    services.terminusdb.enable = true;
  };
}
```
(not sure what the syntax would be for non-flakes `configuration.nix`)

I noticed it tries to load the non-existent dashboard, might remove that entirely or try packaging it? Want to let me know if you spot anything else @philocalyst? You can leave a review here and/or open a PR on my branch targeting my `modules/terminusdb` branch and I'll mark you as a co-author in commits here (if you like).
