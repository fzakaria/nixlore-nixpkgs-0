From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 19:26:15 +0000
Message-ID: <556710.rc3875146641@nixpkgs.nixlore.dev>
In-Reply-To: <556710.rc3874170023@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.rc3874170023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3875146641
X-GitHub-Login: Deric-W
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

I think it is fine, since the [upstream service](https://github.com/fail2ban/fail2ban/blob/86e415a76a98ea7497ba82ed0c5412e8c7c7d8c3/files/fail2ban.service.in) uses this setting (since it is the [default value](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectoryMode=)).

The fail2ban tests are also being extended by this pr to test for access by a non-root user in the fail2ban group.
