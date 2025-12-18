From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 18 Dec 2025 14:07:46 +0000
Message-ID: <463029.rc2631240697@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2631217446@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2631217446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2631240697
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -676,12 +676,37 @@ def switch_to_configuration(
> [...]
> -        extra_env={"NIXOS_INSTALL_BOOTLOADER": "1" if install_bootloader else "0"},
> -        remote=target_host,
> -        sudo=sudo,
> -    )
> +    journalctl = None
> +    unit = "nixos-rebuild-switch-to-configuration"
> +    try:
> +        journalctl = run_wrapper_bg(

When `systemd-run` is not available, we will not use it and instead fallback to using `switch-to-configuration` directly. This is why the code sets `cmd = []` above.
