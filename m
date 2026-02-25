From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Wed, 25 Feb 2026 23:02:33 +0000
Message-ID: <463029.rc2855937634@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2854906434@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2854906434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2855937634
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

I don't know if it is more idiomatic, however I want to ensure the correctness of the code and right now I don't trust this code to be fully corrected, especially considering the user may call `nixos-rebuild switch` multiple times.

The only way we can ensure that the code is corrected is by appending a random string to the service name.
