From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 04 Apr 2026 12:13:22 +0000
Message-ID: <500971.rc3035517320@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3007187649@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3007187649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3035517320
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/test_nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/test_nix_required_mounts.py
> @@ -0,0 +1,226 @@
> [...]
> +            path.parent.mkdir(parents=True, exist_ok=True)
> +
> +            if target == "file":
> +                path.touch()
> +            elif target == "dir":
> +                path.mkdir(parents=True, exist_ok=True)
> +            elif target.startswith("->"):
> +                link_to = target.replace("->", "").strip()

I'm a lot more comfortable with lists and with `@dataclass`es... but honestly, too much ado about nothing, if you like it this way, keep it
