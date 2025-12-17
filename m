From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/reaction: systemd harden, improve nixostest
Date: Wed, 17 Dec 2025 15:08:58 +0000
Message-ID: <471567.rc2627444577@nixpkgs.nixlore.dev>
In-Reply-To: <471567.rc2627394302@nixpkgs.nixlore.dev>
References: <471567@nixpkgs.nixlore.dev> <471567.rc2627394302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471567#discussion_r2627444577
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -177,11 +171,29 @@ in
> [...]
> -          WorkingDirectory = "/var/lib/reaction";
>  
> -          CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
> +          NoNewPrivileges = true;
> +
> +          RuntimeDirectory = "reaction";
> +          RuntimeDirectoryMode = "0750";
> +          WorkingDirectory = "%S/reaction";

Turns out I was wrong, I read to fast, [`%S` is always `/var/lib` for a system service](https://www.man7.org/linux/man-pages/man5/systemd.unit.5.html). Sorry
