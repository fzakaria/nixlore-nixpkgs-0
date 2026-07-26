From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add systemd credential support
Date: Sun, 26 Jul 2026 09:38:34 +0000
Message-ID: <534307.rc3652200063@nixpkgs.nixlore.dev>
In-Reply-To: <534307.rc3453943748@nixpkgs.nixlore.dev>
References: <534307@nixpkgs.nixlore.dev> <534307.rc3453943748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534307#discussion_r3652200063
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -153,7 +153,9 @@ in
>  
>        extraOptions = mkOption {
>          type = types.lines;
> -        default = "";
> +        default = ''
> +          !include /etc/nix/provision.conf

@RaitoBezarius are you fine with this? Or still prefer this being gated by an `mkEnableOption`? 

the `!include` should gracefully work if the file doesn't exist. So there shouldn't be any behavioral change if we include this snippet by default as far as I know
