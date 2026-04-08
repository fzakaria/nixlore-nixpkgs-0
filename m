From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 12:10:34 +0000
Message-ID: <498887.rc3051209324@nixpkgs.nixlore.dev>
In-Reply-To: <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r3051209324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/atuin-programs.nix b/nixos/tests/atuin-programs.nix
> @@ -0,0 +1,44 @@
> [...]
> +    machine.succeed("fish -c 'atuin init fish | source'")
> +
> +    # Verify config file was created
> +    machine.succeed("test -f /etc/xdg/atuin/config.toml")
> +    machine.succeed("grep -q 'auto_sync = false' /etc/xdg/atuin/config.toml")
> +
> +    # Verify daemon socket unit is enabled
> +    machine.succeed("systemctl --user --machine=root@ is-enabled atuin-daemon.socket")

I've found no better way to check this but I don't like it much... Ideally we would ask the atuin cli but that does not support that.
