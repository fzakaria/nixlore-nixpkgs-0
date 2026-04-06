From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add motd files and directories options
Date: Mon, 06 Apr 2026 15:05:57 +0000
Message-ID: <501536.rc3040112991@nixpkgs.nixlore.dev>
In-Reply-To: <501536.rc3029191389@nixpkgs.nixlore.dev>
References: <501536@nixpkgs.nixlore.dev> <501536.rc3029191389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501536#discussion_r3040112991
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -151,7 +151,7 @@ in
>        timerConfig.OnCalendar = cfg.refreshInterval;
>      };
>  
> -    security.pam.services.sshd.showMotd = lib.mkIf cfg.enableMotdInSSHD true;
> +    security.pam.services.sshd.motd.enable = lib.mkIf cfg.enableMotdInSSHD true;
>      users.motdFile = lib.mkIf cfg.enableMotdInSSHD "/var/lib/rust-motd/motd";

> Actually I'm not sure why it uses motdFile here, since it only uses it when it's configured to show the motd in sshd.

I don't remember why I did it like this tbh.
Feel free to drop the `mkIf` from the `users.motdFile` declaration in that module in a follow-up commit.
