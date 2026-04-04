From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 04 Apr 2026 16:22:42 +0000
Message-ID: <500971.rc3035756209@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3007256660@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3007256660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3035756209
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py
> @@ -0,0 +1,325 @@
> [...]
> +        if p in out:
> +            break
> +        out.append(p)
> +
> +    return out
> +
> +
> +def symlink_closure(path: Path) -> list[Path]:

when you mount `/a` there are no parents to inspect. It's when you mount `/a/b/c`, it's not sufficient to just resolve the `c` part but also the parents.
