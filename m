From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: load xt_multiport kernel module
Date: Sat, 15 Aug 2026 04:09:29 +0000
Message-ID: <470784.rc3788450765@nixpkgs.nixlore.dev>
In-Reply-To: <470784.patch.3cc237dce4d1@nixpkgs.nixlore.dev>
References: <470784@nixpkgs.nixlore.dev> <470784.patch.3cc237dce4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470784#discussion_r3788450765
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -460,5 +460,7 @@ in
>      # Benefits from verbose sshd logging to observe failed login attempts,
>      # so we set that here unless the user overrode it.
>      services.openssh.settings.LogLevel = lib.mkDefault "VERBOSE";
> +
> +    boot.kernelModules = [ "xt_multiport" ];

Would it be possible to load the kernel module only when `iptables-multiport` is set as `banaction` in a jail (including the default one)?

If not, can you please add a comment with a short explanation why this module is required (to make sure people do not have to sift through the commit history to get this information).
