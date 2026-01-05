From: "dephiros" <dephiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: fix emoji display on darwin
Date: Mon, 05 Jan 2026 16:39:06 +0000
Message-ID: <477162.rc2662120850@nixpkgs.nixlore.dev>
In-Reply-To: <477162.rc2661874352@nixpkgs.nixlore.dev>
References: <477162@nixpkgs.nixlore.dev> <477162.rc2661874352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477162#discussion_r2662120850
X-GitHub-Login: dephiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
> @@ -14,18 +15,38 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-AJvh6NVFpbPsyzfeii/5muE+i4TwfxhwhDVgMLYOJCM=";
>    };
>  
> +  # On Darwin, bundle termux/wcwidth for proper Unicode 15 emoji support.
> +  # macOS libc has outdated Unicode tables causing wcwidth() to return -1
> +  # for modern emoji, resulting in display corruption.
> +  # See: https://github.com/mawww/kakoune/issues/3059
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin-wcwidth.patch ];

Thanks both for the quick check. Will submit a patch to kakoune and report back.

Update this comment to provide more context:
- `kakoune` seems to replace `ncurses` with its own implementation since [Kakoune 2020.09.01](https://github.com/mawww/kakoune/blob/71ebc48ea81f6738c1f558d233138c32ded12049/doc/pages/changelog.asciidoc#kakoune-20200901)
- The author mentions that ["Bypassing libc for this would allow us to fix that, but it would require Kakoune to include its own database of unicode information, which is something I would like to avoid."](https://github.com/mawww/kakoune/issues/3059#issuecomment-626274239)
