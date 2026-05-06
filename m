From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Wed, 06 May 2026 23:30:10 +0000
Message-ID: <507477.rc3198119522@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3198119522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
> @@ -0,0 +1,122 @@
> [...]
> +        # validate sub-process paths start with "/opt/windscribe". Symlinks
> +        # resolve to /nix/store/... which fails the check and blocks all VPN
> +        # connections. Bind mounts are transparent to realpath().
> +        ExecStartPre = pkgs.writeShellScript "setup-windscribe-mount" ''
> +          # Remove any stale symlink from previous configs
> +          if [ -L /opt/windscribe ]; then
> +            ${pkgs.coreutils}/bin/rm /opt/windscribe
> +          fi

This can be done via tmpfiles, too
