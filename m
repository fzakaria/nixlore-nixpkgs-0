From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Tue, 28 Jul 2026 12:48:38 +0000
Message-ID: <546382.rc3665607773@nixpkgs.nixlore.dev>
In-Reply-To: <546382.patch.10ec429b4c1b@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev> <546382.patch.10ec429b4c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#discussion_r3665607773
X-GitHub-Login: thiagokokada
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

Do we really need to detect if the shell is a TTY or not? Doesn't `nom` itself handle those cases (e.g. if the TTY is not available it disable the colors)?
