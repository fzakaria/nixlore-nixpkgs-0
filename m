From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu-primehack: 1.0.8 -> 1.0.9, fix darwin build
Date: Thu, 22 Oct 2026 17:51:09 +0000
Message-ID: <576892.rc4351670087@nixpkgs.nixlore.dev>
In-Reply-To: <576892.patch.9d114dde4705@nixpkgs.nixlore.dev>
References: <576892@nixpkgs.nixlore.dev> <576892.patch.9d114dde4705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576892#discussion_r4351670087
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
> @@ -52,158 +53,250 @@
> [...]
> +        (fetchpatch {
> +          name = "fmt12.patch"; # https://github.com/dolphin-emu/dolphin/pull/14694
> +          url = "https://github.com/dolphin-emu/dolphin/commit/8328469f5e48ba455d97ad15ebb9289170a662aa.patch";
> +          hash = "sha256-Ua5UVOczVtovhJ2g9UdSq93jXEeP968wlaXBWaYwi/s=";
> +        })
> +
> +        # Rename everything that would collide with dolphin-emu
> +        ./primehack-rename-files.patch

I see potential for `replaceVars` being used here to parametrize for even more dolphin forks, but that may be out of scope for this PR
