From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: Add rootDir argument
Date: Fri, 08 Aug 2025 14:10:32 +0000
Message-ID: <427165.rc2263101846@nixpkgs.nixlore.dev>
In-Reply-To: <427165.rc2260362754@nixpkgs.nixlore.dev>
References: <427165@nixpkgs.nixlore.dev> <427165.rc2260362754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427165#discussion_r2263101846
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -348,6 +356,23 @@ clone_user_rev() {
> [...]
> +
> +    # nix>=2.20 rejects adding symlinked paths to the store, so use realpath
> +    # to resolve to a physical path. https://github.com/NixOS/nix/issues/11941
> +    tmpPath="$(realpath "$(mktemp -d --tmpdir git-checkout-tmp-XXXXXXXX)")"
> +    exit_handlers+=(remove_tmpPath)
> +
> +    tmpOut="$tmpPath/$storePathName"
> +    tmpClone="$tmpPath/clone"

I don't think we need more randomness, so changed it to `$tmpPath/out/*`. Good catch :)
