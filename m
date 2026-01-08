From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus_sasl: add support for MySQL with `auxprop_plugin: sql`
Date: Thu, 08 Jan 2026 07:48:33 +0000
Message-ID: <462806.rc2671262414@nixpkgs.nixlore.dev>
In-Reply-To: <462806.patch.35bfff50a04f@nixpkgs.nixlore.dev>
References: <462806@nixpkgs.nixlore.dev> <462806.patch.35bfff50a04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462806#discussion_r2671262414
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
> @@ -78,11 +81,20 @@ stdenv.mkDerivation rec {
> [...]
> +    "--without-pgsql"
> +  ]
>    ++ lib.optionals (stdenv.targetPlatform.useLLVM or false) [
>      "--disable-sample"
>      "CFLAGS=-DTIME_WITH_SYS_TIME"
>    ];
>  
> +  makeFlags = lib.optionalString enableMySQL "CFLAGS=-I${libmysqlclient.dev}/include/mysql";

```suggestion
  makeFlags = lib.optionals enableMySQL [ "CFLAGS=-I${libmysqlclient.dev}/include/mysql" ];
```
