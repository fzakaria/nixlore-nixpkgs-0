From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromRadicle: simplify
Date: Sun, 01 Mar 2026 19:07:07 +0000
Message-ID: <495576.rc2869676078@nixpkgs.nixlore.dev>
In-Reply-To: <495576.patch.49f00a503bb5@nixpkgs.nixlore.dev>
References: <495576@nixpkgs.nixlore.dev> <495576.patch.49f00a503bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495576#discussion_r2869676078
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-ci-broker/package.nix b/pkgs/by-name/ra/radicle-ci-broker/package.nix
> @@ -66,8 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    meta = {
>      description = "Radicle CI broker";
> -    homepage = "https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:zwTxygwuz5LDGBq255RA2CbNGrz8";
> -    changelog = "https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:zwTxygwuz5LDGBq255RA2CbNGrz8/tree/NEWS.md";
> +    homepage = finalAttrs.src.homeUrl;
> +    changelog = "${finalAttrs.src.homeUrl}/tree/NEWS.md";

IMO we should never refer to `finalAttrs.src` here because `src` is often overridden with something which doesn't have the attrs you are using or something which isn't an attrset at all (e.g. a path to a local dir), so in these cases evaluation would fail here.
