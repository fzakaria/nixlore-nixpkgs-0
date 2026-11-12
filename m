From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Thu, 12 Nov 2026 07:27:50 +0000
Message-ID: <585902.rc4547532915@nixpkgs.nixlore.dev>
In-Reply-To: <585902.rc4529311779@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.rc4529311779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4547532915
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -6,48 +6,93 @@
> [...]
>  }:
>  
> +let
> +  # Snowflake-cli relies on behavior that changes in click 8.2. Most significant is
> +  # `Parameter.make_metavar` require `ctx` argument.
> +  # Without this change there will be an error "There is no active click
> +  # context.".
> +  click_8_1 = python3Packages.click.overridePythonAttrs (_old: rec {

[Upstream issue filed](https://github.com/snowflakedb/snowflake-cli/issues/3175) and referenced
