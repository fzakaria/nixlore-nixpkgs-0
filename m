From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 04 Apr 2026 12:02:51 +0000
Message-ID: <500971.rc3035509321@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3007256660@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3007256660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3035509321
X-GitHub-Login: SomeoneSerge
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

Do I understand you right, you're inspecting parents because the sub-dag `/foo` can have multiple names, `/a` and `/foo`?

Without inspecting anyone's parents:

1. mount `/a=/a`, recurse;
2. the root `/a` is a symlink to `foo`, resolving into `/foo`; mount `/foo=/foo`; recurse
3. `/foo/b` is a symlink, resolving into `/bar`; mount `/bar=/bar`; recurse
4. `/bar/c` is a symlink, resolving into `/baz`; mount `/baz=/baz`; recurse

Result: `/a`, `/foo`, `/bar`, and `/baz` exist in the sandbox; they are mounted successfully because their targets are indeed 3 directories and 1 symlink on the host; `/a/b/c` in the guest passes through the symlink `/a`, `/foo/b/c`, then through the symlink `b`, `/bar/c`, and `c`, `/baz`. When do we need to inspect the parents?
