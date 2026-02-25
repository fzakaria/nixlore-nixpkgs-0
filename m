From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Wed, 25 Feb 2026 19:56:44 +0000
Message-ID: <463029.rc2855117057@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2854917268@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2854917268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2855117057
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -663,6 +665,80 @@ def set_profile(
> [...]
> +    path_to_config: Path,
> +    install_bootloader: bool,
> +    target_host: Remote | None,
> +    sudo: bool,
> +) -> None:
> +    journalctl = None
> +    try:
> +        journalctl = run_wrapper_bg(

agreed, much nicer, not sure what I was thinking. will push when tests succeed.
