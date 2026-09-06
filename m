From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: add option for tunnel type
Date: Sun, 06 Sep 2026 17:51:55 +0000
Message-ID: <560212.rc3944770654@nixpkgs.nixlore.dev>
In-Reply-To: <560212.rc3940897220@nixpkgs.nixlore.dev>
References: <560212@nixpkgs.nixlore.dev> <560212.rc3940897220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560212#discussion_r3944770654
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -263,6 +263,14 @@ in
>            types.submodule {
>              inherit freeformType;
>              options = {
> +              type = lib.mkOption {
> +                type = types.str;

Not sure how often they add new tunnel types, but it's probably not very problematic to keep it as `str` either. We could always just restrict the types later with a deprecation message.
