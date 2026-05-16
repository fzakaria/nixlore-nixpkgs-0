From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sat, 16 May 2026 02:16:36 +0000
Message-ID: <517473.rc3251838336@nixpkgs.nixlore.dev>
In-Reply-To: <517473.patch.5a9cb67b6e53@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.patch.5a9cb67b6e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3251838336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -27,30 +27,35 @@
> [...]
> -          pname = "fido2";
> -          version = "1.2.0";
> -          hash = "sha256-45+VkgEi1kKD/aXlWB2VogbnBPpChGv6RmL4aqDTMzs=";
> +    packageOverrides =
> +      if pythonPackageOverrides != null then
> +        pythonPackageOverrides
> +      else
> +        final: prev: {

re: paperless-ngx: make python overrides injectable 

This is kinda ugly as end user need to replicate at least the existing django and fido2 override. I do not have a better idea right now other than // merge the attrsets.
