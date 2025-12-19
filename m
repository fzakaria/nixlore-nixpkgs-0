From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Fri, 19 Dec 2025 09:25:48 +0000
Message-ID: <463029.rc2634348231@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2631210444@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2631210444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2634348231
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -676,12 +676,37 @@ def switch_to_configuration(
> [...]
> -    run_wrapper(
> -        [*cmd, path_to_config / "bin/switch-to-configuration", str(action)],
> -        extra_env={"NIXOS_INSTALL_BOOTLOADER": "1" if install_bootloader else "0"},
> -        remote=target_host,
> -        sudo=sudo,
> -    )
> +    journalctl = None
> +    unit = "nixos-rebuild-switch-to-configuration"

(it shouldn't be a problem for the service name to change across invocations)
