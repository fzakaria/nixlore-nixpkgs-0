From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add 'index' to module.args of listOf submodule
Date: Tue, 14 Oct 2025 20:32:04 +0000
Message-ID: <445774.rc2430380140@nixpkgs.nixlore.dev>
In-Reply-To: <445774.patch.df9aeab30a03@nixpkgs.nixlore.dev>
References: <445774@nixpkgs.nixlore.dev> <445774.patch.df9aeab30a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445774#discussion_r2430380140
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -719,27 +719,55 @@ let
> [...]
> -                value = map (x: x.optionalValue.value or x.mergedValue) evals;
> -                valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;
> +                # Filtering doesn't affect submodules.
> +                # Because the root of a submodule cannot be used with mkIf.
> +                # If this worked, filtering would introduces paradoxons, for example:
> +                # [ (mkIf (index == 0) { }) { } ]
> +                value = map (x: x.optionalValue.value or x.mergedValue) (
> +                  filter (x: x.optionalValue ? value) evals.res

IIUC assuming `m` is sensitive to the index, a definition like `[ m (lib.mkIf false n) m ]` would produce indexes `0` and `2` instead of `0` and `1`, because of this logic here.
Ideally that could just be fixed, but it might be ok to just fail, i.e. return `[ r1 r2 r3 ]` where `r2` throws an error. That way at least the numbering is predictable in all cases where it produces a valid config.
