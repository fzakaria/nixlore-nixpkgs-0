From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add systemd credential support
Date: Fri, 26 Jun 2026 23:25:01 +0000
Message-ID: <534307.rc3484569499@nixpkgs.nixlore.dev>
In-Reply-To: <534307.rc3453943748@nixpkgs.nixlore.dev>
References: <534307@nixpkgs.nixlore.dev> <534307.rc3453943748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534307#discussion_r3484569499
X-GitHub-Login: RaitoBezarius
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

Shouldn't this be in the body of the NixOS module with a `mkDefault` rather or gated behind `enableCredentials` or something (without mkDefault then)?
