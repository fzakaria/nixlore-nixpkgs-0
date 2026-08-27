From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 18:16:36 +0000
Message-ID: <556710.rc3874617192@nixpkgs.nixlore.dev>
In-Reply-To: <556710.rc3874170023@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.rc3874170023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3874617192
X-GitHub-Login: h7x4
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

This is `/run/fail2ban`. According to the review above, this should only contain the socket. I'll do a double check and come back
