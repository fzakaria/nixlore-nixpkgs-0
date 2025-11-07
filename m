From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: 2.13.4 -> 2.13.5 (and fix build with imagemagick7)
Date: Fri, 07 Nov 2025 23:15:24 +0000
Message-ID: <458322.rc2505815046@nixpkgs.nixlore.dev>
In-Reply-To: <458322.patch.5ea380bca358@nixpkgs.nixlore.dev>
References: <458322@nixpkgs.nixlore.dev> <458322.patch.5ea380bca358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458322#discussion_r2505815046
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gscan2pdf/package.nix b/pkgs/by-name/gs/gscan2pdf/package.nix
> @@ -74,18 +80,11 @@ perlPackages.buildPerlPackage rec {
> [...]
> -      # Substitute the non-free Helvetica font in the tests
> -      sed -i 's|-pointsize|-font ${fontSubstitute} -pointsize|g' t/*.t
> -    '';
> +  postPatch = ''
> +    # Required for the program to properly load its SVG assets
> +    substituteInPlace bin/gscan2pdf \
> +      --replace "/usr/share" "$out/share"
> +  '';

```suggestion
  # Required for the program to properly load its SVG assets
  postPatch = ''
    substituteInPlace bin/gscan2pdf \
      --replace-fail "/usr/share" "$out/share"
  '';
```

Should be showing a warning about deprecated behavior. https://github.com/NixOS/nixpkgs/issues/356002
