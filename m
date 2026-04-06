From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add motd files and directories options
Date: Mon, 06 Apr 2026 07:34:58 +0000
Message-ID: <501536.rc3038401647@nixpkgs.nixlore.dev>
In-Reply-To: <501536.rc3029191389@nixpkgs.nixlore.dev>
References: <501536@nixpkgs.nixlore.dev> <501536.rc3029191389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501536#discussion_r3038401647
X-GitHub-Login: andre4ik3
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

Actually I'm not sure why it uses motdFile here, since it only uses it when it's configured to show the motd in sshd. When that option is not enabled, I can't see anywhere how it shows the motd on the tty, maybe it's supposed to require manual setup. I am not sure, when I was updating this module I was just updating for the new-style `motd.enable` option.
