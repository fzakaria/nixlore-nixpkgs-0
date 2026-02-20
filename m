From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Fri, 20 Feb 2026 15:52:18 +0000
Message-ID: <468378.rc2833881634@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2833881634
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,152 @@
> [...]
> +    - [permissive] wether to apply checks permissive or reciprocal
> +    - [license] license expression which to check
> +  */
> +  evaluateProperty =
> +    predicate: permissive: license:
> +    let
> +      OR = if permissive then lib.any else lib.all;
> +      AND = if permissive then lib.all else lib.any;

I'm a bit surprised to see `lib.any` for the `AND` operator. Maybe we need to better document the intent of the `permissive` argument, or add more tests that show that the current setup does what we expect it to do.
