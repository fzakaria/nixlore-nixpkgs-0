From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 18 Dec 2025 17:13:03 +0000
Message-ID: <463029.rc2631897007@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2631210444@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2631210444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2631897007
X-GitHub-Login: Atemu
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

(perhaps even a nix-level constant so that this doesn't break when someone changes the service name.)
