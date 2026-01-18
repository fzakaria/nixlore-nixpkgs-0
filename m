From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/sshguard: fix, various improvements, add nixos tests
Date: Sun, 18 Jan 2026 11:23:44 +0000
Message-ID: <453278.rc2702334327@nixpkgs.nixlore.dev>
In-Reply-To: <453278.patch.043df2261195@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev> <453278.patch.043df2261195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278#discussion_r2702334327
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
> @@ -95,80 +74,250 @@ in
> [...]
> +        # The sshguard ipsets must exist before we invoke
> +        # iptables. sshguard creates the ipsets after startup if
> +        # necessary, but if we let sshguard do it, we can't reliably add
> +        # the iptables rules because postStart races with the creation
> +        # of the ipsets. So instead, we create both the ipsets and
> +        # firewall rules before sshguard starts.
> +        ExecStartPre =
> +          lib.optionals config.networking.firewall.enable [

It would be great to have this whole `ExecStartPre` to be only done if `config.networking.firewall.enable && config.networking.nftables.enable`. Else it throws iptables in the mix without any use.

And writing this comment: Isn't `config.networking.firewall.enable` superfluous or could even be explicitly set by the module? Because if you don't have the firewall, there is no use in having sshguard running
