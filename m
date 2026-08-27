From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 17:30:27 +0000
Message-ID: <556710.rc3874170023@nixpkgs.nixlore.dev>
In-Reply-To: <556710.patch.6960e2c3acd8@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.patch.6960e2c3acd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3874170023
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -400,7 +400,7 @@ in
>          # Security
>          NoNewPrivileges = true;
>          # Directory
> -        RuntimeDirectoryMode = "0750";
> +        RuntimeDirectoryMode = "0755";

Why is this? In the runtime directory (`/var/lib/fail2ban` by default) the ban database is typically stored, and giving the world read-only access to it seems not like the greatest idea in the world, but I may be wrong here.
