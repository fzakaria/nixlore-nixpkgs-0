From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/sshguard: fix, various improvements, add nixos tests
Date: Sun, 18 Jan 2026 11:31:03 +0000
Message-ID: <453278.rc2702338863@nixpkgs.nixlore.dev>
In-Reply-To: <453278.rc2702334327@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev> <453278.rc2702334327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278#discussion_r2702338863
X-GitHub-Login: h7x4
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

Latest commits does this.

While I doubt anyone would use this without a firewall, it's technically possible to provide it a `BACKEND` that does something else, possibly interacting with external firewalls or similar. I'd rather just leave the `config.networking.firewall.enable` here for now.
