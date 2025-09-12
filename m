From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support new versions of Nix
Date: Fri, 12 Sep 2025 14:38:05 +0000
Message-ID: <442389.rc2344460592@nixpkgs.nixlore.dev>
In-Reply-To: <442389.patch.79d763405162@nixpkgs.nixlore.dev>
References: <442389@nixpkgs.nixlore.dev> <442389.patch.79d763405162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442389#discussion_r2344460592
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -61,11 +61,18 @@ def symlink_parents(p: Path) -> List[Path]:
>      return out
>  
>  
> -def get_strings(drv_env: dict, name: str) -> List[str]:
> -    if "__json" in drv_env:
> -        return list(json.loads(drv_env["__json"]).get(name, []))
> +def get_required_system_features(parsed_drv: dict) -> List[str]:
> +    drv_env = parsed_drv.get("env", {})

Let's move down to break up `if` and `elif`?
