From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix gdk-pixbuf-loader on Darwin
Date: Wed, 13 May 2026 19:24:20 +0000
Message-ID: <516039.rc3236892322@nixpkgs.nixlore.dev>
In-Reply-To: <516039.patch.fcb93515f3a1@nixpkgs.nixlore.dev>
References: <516039@nixpkgs.nixlore.dev> <516039.patch.fcb93515f3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516039#discussion_r3236892322
X-GitHub-Login: eclairevoyant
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

```suggestion
    (fetchpatch {
```

Use `fetchpatch` and update the hash to `""`. `fetchpatch2` has issues with hash stability and gitlab doesn't support `full_index` parameter as far as I'm aware.
