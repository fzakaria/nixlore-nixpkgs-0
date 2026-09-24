From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autoUpgrade: re-introduce reboot triggers
Date: Thu, 24 Sep 2026 17:54:08 +0000
Message-ID: <476361.rc4096750095@nixpkgs.nixlore.dev>
In-Reply-To: <476361.patch.f94a3a92bf52@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev> <476361.patch.f94a3a92bf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361#discussion_r4096750095
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -197,133 +214,242 @@ in
> [...]
> +            upgradeFlag = lib.optional (cfg.channel == null && cfg.flake == null && cfg.upgrade) "--upgrade";
> +            emptyTriggers = pkgs.writeText "empty-reboot-triggers" "{}";
> +          in
> +          if cfg.allowReboot then
> +            # bash
> +            ''
> +              echo "Running nixos-rebuild boot..."
> +              new_configuration="$(

Previous version looked more straightforward:
```bash
${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
booted="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
```
Why subshell? 👀
