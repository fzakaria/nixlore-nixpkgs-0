From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Tue, 28 Jul 2026 16:22:27 +0000
Message-ID: <546382.rc3667352706@nixpkgs.nixlore.dev>
In-Reply-To: <546382.rc3665607773@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev> <546382.rc3665607773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#discussion_r3667352706
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -51,6 +52,19 @@
> [...]
> +def ambient_nom_available_as(nom_cmd: str) -> bool:
> +    """Detect nix-output-monitor in the ambient environment.
> +
> +    nix-output-monitor is never a dependency of this package; it is only
> +    picked up when it is already in PATH, and only when stderr is a terminal
> +    (it draws its build tree there).
> +    """
> +    use_nom = sys.stderr.isatty() and shutil.which(nom_cmd) is not None

I've kept the `sys.stderr.isatty()` checks per @maralorn above.
