From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 14 Mar 2026 21:53:39 +0000
Message-ID: <493229.rc2935878230@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2935859466@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2935859466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2935878230
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -238,18 +239,36 @@ def nix_copy(to_host: Remote, from_host: Remote) -> None:
> [...]
> -        nixos_config /= "default.nix"
> -
> -    if nixos_config.exists():
> -        run_wrapper([os.getenv("EDITOR", "nano"), nixos_config], check=False)
> +    editor = os.getenv("EDITOR", "nano")
> +    if build_attr.attr:
> +        args = [editor]
> +        if re.findall(r"emacs|nano|vim|kak", editor):

I would much prefer this to be removed, or at least moved to its own PR. There is no reason to bundle those changes with the other changes related to `system.nix`.
