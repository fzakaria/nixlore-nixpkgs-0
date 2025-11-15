From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stevenblack: add whitelist
Date: Sat, 15 Nov 2025 05:14:03 +0000
Message-ID: <461000.rc2529585022@nixpkgs.nixlore.dev>
In-Reply-To: <461000.patch.f586f5705b21@nixpkgs.nixlore.dev>
References: <461000@nixpkgs.nixlore.dev> <461000.patch.f586f5705b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461000#discussion_r2529585022
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
> @@ -35,10 +47,19 @@ in
>        default = [ ];
>        description = "Additional blocklist extensions.";
>      };
> +
> +    whitelist = mkOption {
> +      type = types.listOf types.str;

Could we use some naive regex instead of `types.str`? I'm a bit wary of people accidentally typing in something wrong and it doesn't immediately get caught, since it'll just lead to silent breakages in a lot of hard-to-debug places. Your sed pattern creation also generally expects a "." in the string, so let's enforce that at _minimum_.

Something super simple like `types.strMatching ".+\\.[^\\.]+"` should work.
