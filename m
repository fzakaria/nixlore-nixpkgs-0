From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add motd files and directories options
Date: Mon, 06 Apr 2026 07:29:17 +0000
Message-ID: <501536.rc3038383984@nixpkgs.nixlore.dev>
In-Reply-To: <501536.rc3029191389@nixpkgs.nixlore.dev>
References: <501536@nixpkgs.nixlore.dev> <501536.rc3029191389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501536#discussion_r3038383984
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

Well, that and it sets it as the motd file everywhere, since rust-motd is supposed to be the "owner" of the motd (i.e. render it entirely and not as a dropin file). It could also work by symlinking it to /etc/motd, on one hand that would make more sense since a lot of programs (e.g. sshd built-in motd functionality) read /etc/motd by default, on the other hand setting motdFile produces a better error message when the user sets their own motdFile, that there is a conflicting definition of that option, instead of a conflicting definition of the /etc/motd symlink.
