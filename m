From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 09:00:11 +0000
Message-ID: <456989.rc2533248263@nixpkgs.nixlore.dev>
In-Reply-To: <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2533248263
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -126,49 +117,136 @@ in
> [...]
>  
> -      user = lib.mkOption {
> -        type = lib.types.str;
> -        default = name;
> -        description = "User account under which MPD runs.";
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = lib.elem cfg.settings.bind_to_address [

I'm not entirely sure I'm sold on this idea. I think there is some value in having the user explicitly say that the service should be let through the firewall.

Considering the default address is `127.0.0.1` and that most machines running mpd likely will be behind a home router, it's not a big deal. This is probably not the first module to do this either. But I still find it a bit spooky that I could accidentally open the firewall through misconfiguration seemingly unrelated to the firewall.
