From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 26 Feb 2026 12:04:59 +0000
Message-ID: <463029.rc2858653149@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2854906434@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2854906434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2858653149
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -663,6 +665,80 @@ def set_profile(
> [...]
> +    try:
> +        journalctl = run_wrapper_bg(
> +            [
> +                "journalctl",
> +                "-f",
> +                f"--unit={SYSTEMD_RUN_UNIT_NAME}",
> +                "--output=cat",
> +                "--since=now",

At least my zsh I can auto-complete the service names with TAB, so I am sure there is a way to list all services. Then it is quite easy to know what would be the most recent activation, it would have the highest number.
