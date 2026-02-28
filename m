From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Sat, 28 Feb 2026 19:25:01 +0000
Message-ID: <463029.rc2867796923@nixpkgs.nixlore.dev>
In-Reply-To: <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2867796923
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -663,6 +664,79 @@ def set_profile(
> [...]
> +    unique_unit_name = SYSTEMD_RUN_UNIT_PREFIX + "-" + uuid.uuid4().hex[:8]
> +    journalctl = run_wrapper_bg(
> +        [
> +            "journalctl",
> +            "-f",
> +            f"--unit={unique_unit_name}",
> +            "--output=cat",
> +            "--since=now",

Do we still need this flag? If not can we remove?
