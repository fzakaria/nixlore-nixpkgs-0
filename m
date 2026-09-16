From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Wed, 16 Sep 2026 16:37:47 +0000
Message-ID: <519077.rc4028420337@nixpkgs.nixlore.dev>
In-Reply-To: <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r4028420337
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10088,6 +10088,8 @@ with pkgs;
>  
>    ultrastar-manager = libsForQt5.callPackage ../tools/misc/ultrastar-manager { };
>  
> +  ut2004Packages = recurseIntoAttrs (callPackage ../by-name/ut/ut2004/packages.nix { });
> +

- `ut2004` is made available via `package.nix`, which is discovered by `pkgs/top-level/by-name-overlay.nix`. There's no need to list it explicitly in `pkgs/top-level/all-packages.nix`.
- the change also provides other derivations: `image.nix` and `data.nix`, they're made available via `packages.nix`, but it's not picked automatically so it's registered manually under `ut2004Packages` in `all-packages.nix`.
