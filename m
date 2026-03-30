From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 30 Mar 2026 08:42:01 +0000
Message-ID: <500971.rc3008372051@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3007187649@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3007187649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3008372051
X-GitHub-Login: tfc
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

i tried multiple ways of encoding example folder trees and found this one to be nicest to read and especially to write. less quotation to stumble over. do you have hard feelings for/against this? Is this style decision another discussion that we need to resolve?
