From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Tue, 10 Nov 2026 19:10:22 +0000
Message-ID: <585902.rc4529311779@nixpkgs.nixlore.dev>
In-Reply-To: <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4529311779
X-GitHub-Login: sarahec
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

@pbsds We need a judgement call. This goes against [no new packages overrides](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs0, but it's much cleaner than publishing multiple versions of `click`. One other package overrides `click`: `codecov-cli`.

My inclination is to allow it, but we need to have an upstream issue filed and referenced as well.
