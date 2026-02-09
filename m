From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 15:49:19 +0000
Message-ID: <488014.rc2783381847@nixpkgs.nixlore.dev>
In-Reply-To: <488014.patch.5991eab94f05@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.patch.5991eab94f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2783381847
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
> @@ -4,47 +4,27 @@
> [...]
>      meta = {
>        maintainers = mkOption {
> -        type = listOfMaintainers;
> +        type =
> +          let
> +            allMaintainers = lib.attrValues lib.maintainers;
> +          in
> +          lib.types.addCheck sourceList (lib.all (v: lib.elem v allMaintainers))

pre-existing: this is a linear search
