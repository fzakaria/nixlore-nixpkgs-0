From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkmark: fix build with vulkan-headers >= 1.4.333
Date: Thu, 05 Feb 2026 14:13:53 +0000
Message-ID: <485052.rc2769398978@nixpkgs.nixlore.dev>
In-Reply-To: <485052.patch.b6f20537edba@nixpkgs.nixlore.dev>
References: <485052@nixpkgs.nixlore.dev> <485052.patch.b6f20537edba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485052#discussion_r2769398978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkmark/package.nix b/pkgs/by-name/vk/vkmark/package.nix
> @@ -28,6 +29,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Fix build with vulkan-headers >= 1.4.333
> +    # Remove once https://github.com/vkmark/vkmark/pull/80 is included in a release
> +    (fetchpatch2 {
> +      url = "https://github.com/vkmark/vkmark/commit/abc5fc8495692df968636c29f44719e0999a73b5.patch?full_index=1";
> +      hash = "sha256-9zr9UyRVIlCcxfwHXBEjNxR+kTee87HLERmsAkMGjMg=";
> +    })
> +    (fetchpatch2 {
> +      url = "https://github.com/vkmark/vkmark/commit/ab3f3d709e2f93859b528b1ace56423675940290.patch?full_index=1";

Those are not merged PRs, please vendor the patches
