From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 19:16:42 +0000
Message-ID: <556710.rc3875079534@nixpkgs.nixlore.dev>
In-Reply-To: <556710.rc3874170023@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.rc3874170023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3875079534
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

I'm sorry for causing confusion here (I parsed this as `StateDirectory` in my head for some reason), I think you're correct here about the security implications. I will have a look now to see how this works inside a VM, but given that you've tested it then this mode is probably somewhat fine? Access to the pid file is fine, process information can be considered somewhat public, given that [`ProtectProc`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectProc=) is fairly commonly used for other services if process information is a concern somehow. The socket is managed by systemd, so that file will not inherit the directory's permissions anyway.
