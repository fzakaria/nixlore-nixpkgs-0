From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix gdk-pixbuf-loader on Darwin
Date: Wed, 13 May 2026 23:25:58 +0000
Message-ID: <516039.rc3238016238@nixpkgs.nixlore.dev>
In-Reply-To: <516039.rc3236892322@nixpkgs.nixlore.dev>
References: <516039@nixpkgs.nixlore.dev> <516039.rc3236892322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516039#discussion_r3238016238
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
> @@ -65,6 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-/KDqKNHyj5XIQH0lefRwLawIXnx1hkTayotA0eByygw=";
>    };
>  
> +  # FIXME: This patch should be made unconditional the next time librsvg is
> +  # updated.
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # https://gitlab.gnome.org/GNOME/librsvg/-/work_items/1161
> +    (fetchpatch2 {

This patch is an ordinary file sitting in the GitLab repo, not a generated diff for a commit, so we don't have to worry about it changing.
