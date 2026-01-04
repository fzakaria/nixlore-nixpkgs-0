From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix write_version_suffix with --file
Date: Sun, 04 Jan 2026 12:47:52 +0000
Message-ID: <474438.rc2659641087@nixpkgs.nixlore.dev>
In-Reply-To: <474438.patch.b30b1a265bfb@nixpkgs.nixlore.dev>
References: <474438@nixpkgs.nixlore.dev> <474438.patch.b30b1a265bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474438#discussion_r2659641087
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -355,6 +355,38 @@ def get_build_image_variants(
> [...]
> +    build_attr: BuildAttr,
> +    instantiate_flags: Args | None = None,
> +) -> Path | None:
> +    path = (
> +        f'"{build_attr.path.resolve()}"'
> +        if isinstance(build_attr.path, Path)
> +        else build_attr.path
> +    )

I think this should be moved to `BuildAttr` model as a method, something like `resolved_path()`.
