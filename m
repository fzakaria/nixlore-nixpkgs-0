From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 26 Feb 2026 15:08:25 +0000
Message-ID: <463029.rc2859573984@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2854906434@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2854906434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2859573984
X-GitHub-Login: jmbaur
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

It is never the intention of switch-to-configuration to allow for more than one switch to run at the same time. There is even a file lock that is held (at /run/nixos/switch-to-configuration.lock IIRC) for most of the program's life that will prevent other switches from occurring.
