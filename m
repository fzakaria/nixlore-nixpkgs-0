From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 15:38:33 +0000
Message-ID: <500971.rc2954376328@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2954369889@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2954369889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2954376328
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -100,6 +125,73 @@ def validate_mounts(pattern: Pattern) -> List[Tuple[PathString, PathString, bool
> [...]
> +        if not (host_path.is_dir() or host_path.is_symlink()):
> +            continue
> +
> +        # assert host_path_str == guest_path_str, (host_path_str, guest_path_str)
> +
> +        paths = [host_path] + list(
> +            child for child in host_path.iterdir() if host_path.is_dir()
> +        )

`[host_path, *[child for child in ...]]`
