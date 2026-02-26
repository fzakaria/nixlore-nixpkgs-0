From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 26 Feb 2026 10:41:38 +0000
Message-ID: <463029.rc2858270264@nixpkgs.nixlore.dev>
In-Reply-To: <463029.patch.15acaca6c64e@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.patch.15acaca6c64e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2858270264
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host-interrupted.nix b/nixos/tests/nixos-rebuild-target-host-interrupted.nix
> @@ -0,0 +1,237 @@
> [...]
> +
> +      with subtest("Deploy to alice@target via reverse ssh"):
> +        deployer.wait_for_unit("multi-user.target")
> +        # Uses TTY/send_chars instead of deployer.succeed to set NIX_SSHOPTS
> +        deployer.send_chars("NIX_SSHOPTS=\"-p 2222\" nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host alice@localhost --sudo\n")
> +
> +        # the connection breaks, but the 'switch' should now continue in the background:
> +        deployer.wait_until_tty_matches("1", "error: while running command with remote sudo")

Is there a better way to check if the `switch` is continuing in background? Maybe by allowing it to progress successfully and checking `Done. The new configuration is` text?
