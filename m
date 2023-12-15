From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Fri, 15 Dec 2023 11:03:28 +0000
Message-ID: <254299.rc1427847795@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1427580563@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1427580563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1427847795
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  );
> +
> +  patches = [
> +    # pull missing definitions (https://github.com/Eisenwave/voxel-io/pull/3)
> +    (
> +      fetchpatch {
> +        name = "add-std-includes.patch";
> +        url = "https://web.archive.org/web/20230914180442/https://patch-diff.githubusercontent.com/raw/Eisenwave/voxel-io/pull/3.diff";

Changed that as requested. Still, I'd like to point out that @dotlambda previously asked for stable URLs from which building in the far future is possible (see https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1323164906). The most straightforward way I know to achieve this is `archive.org`. `github.com` is known to lose commit information through garbage collection, e.g. in case of forced pushes.
