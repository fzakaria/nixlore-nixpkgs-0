From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Fri, 03 Jul 2026 16:56:39 +0000
Message-ID: <537659.rc3521112746@nixpkgs.nixlore.dev>
In-Reply-To: <537659.rc3516765844@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev> <537659.rc3516765844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#discussion_r3521112746
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta-types.nix b/lib/meta-types.nix
> @@ -145,7 +147,11 @@ lib.fix (self: {
>      in
>      {
>        name = "union<${concatStringsSep "," (map (t: t.name) types)}>";
> -      verify = v: any (func: func v) funcs;
> +      # Composed once at construction to avoid a closure allocation and an `any` primop call per verification.
> +      verify = foldl' (

Could just special‐case length 2 if we don’t want to change the interface for whatever reason.
