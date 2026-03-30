From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 30 Mar 2026 02:58:46 +0000
Message-ID: <500971.rc3007276018@nixpkgs.nixlore.dev>
In-Reply-To: <500971.r4027656479@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.r4027656479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3007276018
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/test_nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/test_nix_required_mounts.py
> @@ -0,0 +1,226 @@
> [...]
> +            "baz": "dir",
> +            "a": "-> foo",
> +            "foo/b": "-> ../bar",
> +            "bar/c": "-> ../baz",
> +        }
> +    )
> +
> +    assert symlink_closure(root / "a/b/c"), [

1. Did you mean a comparison here?
2. As commented at the function, and now even seeing the example, I'm not sure why inspect parents?
