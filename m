From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Tue, 28 Jul 2026 16:18:01 +0000
Message-ID: <546382.rc3667314861@nixpkgs.nixlore.dev>
In-Reply-To: <546382.patch.10ec429b4c1b@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev> <546382.patch.10ec429b4c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#discussion_r3667314861
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -51,17 +52,31 @@
> [...]
> +def use_nix_or_nom(nix_cmd: str, nom_cmd: str, use_nom: bool) -> str:
> +    """Select between plain Nix and nix-output-monitor for a build.
> +
> +    nix-output-monitor is never a dependency of this package; even when its
> +    use is enabled, it is only picked up when it is already in PATH, and only
> +    when stderr is a terminal (it draws its build tree there).
> +    """
> +    if use_nom and sys.stderr.isatty() and shutil.which(nom_cmd) is not None:

Please use `logger.warning(...)` here if `use_nom == true` and `shutil.which(nom_cmd) is None`.
