From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 28 Feb 2026 15:01:40 +0000
Message-ID: <487944.rc2867546745@nixpkgs.nixlore.dev>
In-Reply-To: <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev> <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944#discussion_r2867546745
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -23,10 +42,42 @@ let
> [...]
>                    ;
>                  ${if value ? "outputs" then "outputs" else null} = lib.listToAttrs (
> -                  lib.map (x: {
> -                    name = x;
> -                    value = null;
> -                  }) value.outputs
> +                  lib.map (
> +                    x:

Same, although pre-existing
