From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 12:01:17 +0000
Message-ID: <456989.rc2533797677@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533248263@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533248263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2533797677
X-GitHub-Login: doronbehar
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

> But I still find it a bit spooky that I could accidentally open the firewall through misconfiguration seemingly unrelated to the firewall.

I agree, and I have 2 suggestions:

- Warn about this in the `bind_to_address` documentation.
- Open the firewall only if `bind_to_address == "any"`.

What do you think?
