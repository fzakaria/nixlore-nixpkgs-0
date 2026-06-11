From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Thu, 11 Jun 2026 00:18:02 +0000
Message-ID: <530106.rc3392414314@nixpkgs.nixlore.dev>
In-Reply-To: <530106.rc3390448759@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.rc3390448759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3392414314
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -18,7 +24,11 @@ let
>  in
>  {
>    options.security.run0 = {
> -    wheelNeedsPassword = lib.mkOption {
> +    enable = mkEnableOption "support for run0" // {
> +      default = true;
> +    };

>The module did not have a global guard, but by default it did straight nothing. So we can't take functionality away either if we make it opt-in.

seems that way to me. didn't notice this before heh.

from peeping the changes directly i'm happy enough with this state for now. this weekend i should be able to pull it in and properly test it if there hasn't been enough eyes on it by then.

i'll see if we can organise the unwrappening through staging at a later date. it would be nice to get rid of it, and this has motivated me about it a bit.

thanks @mweinelt :)
