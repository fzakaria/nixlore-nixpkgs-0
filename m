From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:23:06 +0000
Message-ID: <442066.rc2366275457@nixpkgs.nixlore.dev>
In-Reply-To: <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366275457
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -32,27 +36,35 @@ let
> [...]
>  in
>  # TODO: Consider optimising this using `builtins.deepSeq packageFiles`,
>  # which could free up the above thunks and reduce GC times.
>  # Currently this would be hard to measure until we have more packages
>  # and ideally https://github.com/NixOS/nix/pull/8895
>  self: super:
>  {
> +  _isAlias = name: packages.${name}.type or null == "alias";

I think we should use double underscores for this, to match `__spliced` and the like.
