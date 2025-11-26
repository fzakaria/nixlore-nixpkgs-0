From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkp224o: add optional regex support
Date: Wed, 26 Nov 2025 15:50:59 +0000
Message-ID: <465288.rc2565542264@nixpkgs.nixlore.dev>
In-Reply-To: <465288.patch.cf2e36541c3d@nixpkgs.nixlore.dev>
References: <465288@nixpkgs.nixlore.dev> <465288.patch.cf2e36541c3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465288#discussion_r2565542264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkp224o/package.nix b/pkgs/by-name/mk/mkp224o/package.nix
> @@ -4,7 +4,16 @@
> [...]
> +  batchSize ? 2048,
>  }:
> +let
> +  globalConfigureFlags = [
> +    "--enable-batchnum=${builtins.toString batchSize}"
> +  ]
> +  ++ lib.optionals regexSupport [ "--enable-regex=yes" ];
> +in

```suggestion

```
