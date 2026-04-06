From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 06 Apr 2026 20:34:06 +0000
Message-ID: <500971.rc3041548667@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3041548667
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/test_nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/test_nix_required_mounts.py
> @@ -0,0 +1,205 @@
> [...]
> +    ss = lambda unsorted_paths: sorted(map(str, unsorted_paths))
> +
> +    assert ss(
> +        discover_reachable_paths(
> +            [root / "c", root / "f"], follow_symlinks=True
> +        )
> +    ) == ss(
> +        # fmt: off

Ah, just noticed that compared to 1bc2682aef7828239da4c66daa752df322f615bc is that on error this prints out the /build/source/...-prefixed paths =\

That said, comparing lists instead of multiline strings is obviously nice, and the fixture feature is also neat
