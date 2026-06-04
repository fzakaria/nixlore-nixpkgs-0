From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Thu, 04 Jun 2026 09:50:18 +0000
Message-ID: <526560.rc3355047038@nixpkgs.nixlore.dev>
In-Reply-To: <526560.patch.fac55aa3ba58@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev> <526560.patch.fac55aa3ba58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#discussion_r3355047038
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -157,10 +176,10 @@ buildNpmPackage (finalAttrs: {
> [...]
>  
>    meta = {
> -    description = "Tunneled reverse proxy server with identity and access control";
> +    description = "Tunneled reverse proxy server with identity and access control${editionMetadata.descriptionSuffix}";
>      homepage = "https://github.com/fosrl/pangolin";
>      changelog = "https://github.com/fosrl/pangolin/releases/tag/${finalAttrs.version}";
> -    license = lib.licenses.agpl3Only;
> +    inherit (editionMetadata) license;

```suggestion
    license = lib.licenses.agpl3Only;
```
