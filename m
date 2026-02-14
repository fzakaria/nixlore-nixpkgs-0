From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: 0.12.0 -> 0.20.0
Date: Sat, 14 Feb 2026 19:44:04 +0000
Message-ID: <490134.rc2807844801@nixpkgs.nixlore.dev>
In-Reply-To: <490134.patch.aaa9da61bfa0@nixpkgs.nixlore.dev>
References: <490134@nixpkgs.nixlore.dev> <490134.patch.aaa9da61bfa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490134#discussion_r2807844801
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -3,32 +3,53 @@
> [...]
> +
> +  checkFlags = [
> +    "--skip=tests::test_read_config_from_reader"
> +    "--skip=tests::test_addons_config_parsing"
> +    "--skip=tests::test_config_without_general_section"
> +    "--skip=tests::test_general_config_parsing"
> +    "--skip=tests::test_partial_general_config"
> +  ];

If you want - you can potentially see if adding the `writableTmpDirAsHomeHook` might be able to fix these tests so you don't have to skip them! I think I introduced this package prior to this being a thing.

https://github.com/nixos/nixpkgs/blob/2b115ef0cc14ebbc2ce66873873531eb7ba67b44/doc/languages-frameworks/python.section.md#L2105-L2105
