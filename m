From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Mon, 18 Aug 2025 07:39:30 +0000
Message-ID: <434360.rc2281551260@nixpkgs.nixlore.dev>
In-Reply-To: <434360.rc2281543651@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.rc2281543651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2281551260
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchradicle/default.nix b/pkgs/build-support/fetchradicle/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  let
> +    namespacePrefix = lib.optionalString (node != null) "refs/namespaces/${node}/";
> +    rev' = if tag != null then "refs/tags/${tag}" else rev;
> +  in
> +
> +  fetchgit (
> +    {
> +      url = "https://${seed}/${repo}.git";

I think so. @lorenzleutgeb was doing the same in https://github.com/radicle-nix/radicle-nix/blob/22f8a86021b088c385cf3d2913e8ef3fac0ec619/pkg/fetchFromRadicleBridge/package.nix#L16
