From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add systemd credential support
Date: Sun, 26 Jul 2026 10:48:00 +0000
Message-ID: <534307.rc3652308899@nixpkgs.nixlore.dev>
In-Reply-To: <534307.rc3453943748@nixpkgs.nixlore.dev>
References: <534307@nixpkgs.nixlore.dev> <534307.rc3453943748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534307#discussion_r3652308899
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

Fine by me, with a comment explaining this refers to sd-credentials support and has no consequence if the file doesn't exist.
