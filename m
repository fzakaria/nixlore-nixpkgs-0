From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: allow to explicitly close firewall without a warning
Date: Thu, 29 Jan 2026 11:23:41 +0000
Message-ID: <484995.rc2741169001@nixpkgs.nixlore.dev>
In-Reply-To: <484995.rc2741156695@nixpkgs.nixlore.dev>
References: <484995@nixpkgs.nixlore.dev> <484995.rc2741156695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484995#discussion_r2741169001
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -143,8 +143,8 @@ in
>        };
>  
>        openFirewall = lib.mkOption {
> -        type = lib.types.bool;
> -        default = false;

> It might be more ergonomic if we set the type to be either Boolean or some special string that disabled the warning. null is meaningless, especially since its behaviour is not defined in the option description.

I agree. Either with `null` or a specific string the description will have to be modified. If I'll modify the description to explain the meaning of `null` would you be satisfied?
