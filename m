From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Wed, 06 May 2026 23:30:41 +0000
Message-ID: <507477.rc3198120846@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3198120846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
> @@ -0,0 +1,122 @@
> [...]
> +          ${pkgs.coreutils}/bin/mkdir -p /opt/windscribe
> +          # Always unmount and remount to pick up new store paths after rebuilds.
> +          # Without this, a stale mount serves old (possibly broken) binaries.
> +          if ${pkgs.util-linux}/bin/mountpoint -q /opt/windscribe; then
> +            ${pkgs.util-linux}/bin/umount /opt/windscribe
> +          fi
> +          ${pkgs.util-linux}/bin/mount --bind ${cfg.package}/opt/windscribe /opt/windscribe
> +          ${pkgs.util-linux}/bin/mount -o remount,bind,ro /opt/windscribe

There is a systemd unit option that does exactly this - bind mount a directory.
