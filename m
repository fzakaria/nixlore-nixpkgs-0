From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Thu, 04 Jun 2026 09:49:02 +0000
Message-ID: <526560.rc3355039137@nixpkgs.nixlore.dev>
In-Reply-To: <526560.patch.fac55aa3ba58@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev> <526560.patch.fac55aa3ba58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#discussion_r3355039137
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -24,10 +25,25 @@ let
> [...]
> +      };
> +    }
> +    .${edition};
>  in
>  
>  buildNpmPackage (finalAttrs: {
> -  pname = "pangolin";
> +  inherit (editionMetadata) pname;

```suggestion
  pname = "pangolin";
```
