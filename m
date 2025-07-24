From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 12:09:18 +0000
Message-ID: <427007.rc2228333590@nixpkgs.nixlore.dev>
In-Reply-To: <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2228333590
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/peertube.nix b/nixos/tests/web-apps/peertube.nix
> @@ -1,8 +1,11 @@
> [...]
> +  { lib, pkgs, ... }:
>    {
>      name = "peertube";
> -    meta.maintainers = with pkgs.lib.maintainers; [ izorkin ];
> +    meta.maintainers = with lib.maintainers; [
> +      izorkin
> +      lib.teams.ngi
> +    ];

Doesn't look quite right:
```
nix-repl> :p nixosTests.peertube.meta.maintainers
[
  {
    # izorkin details here
  }
  {
    members = [
      # list of attrsets of ngi team member details here
    ];
    scope = "Maintain NGI-supported software.";
    shortName = "NGI";
  }
]
```
(At least) VM tests don't support `meta.teams` yet, so this needs to be a list of maintainer attrsets:
```suggestion
    meta.maintainers =
      (with lib.maintainers; [
        izorkin
      ])
      ++ lib.teams.ngi.members;
```
