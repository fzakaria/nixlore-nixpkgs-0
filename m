From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libre-caslon: use installFonts
Date: Sun, 26 Apr 2026 23:19:38 +0000
Message-ID: <513799.rc3144335669@nixpkgs.nixlore.dev>
In-Reply-To: <513799.patch.2b0b15e10c9e@nixpkgs.nixlore.dev>
References: <513799@nixpkgs.nixlore.dev> <513799.patch.2b0b15e10c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513799#discussion_r3144335669
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libre-caslon/package.nix b/pkgs/by-name/li/libre-caslon/package.nix
> @@ -13,27 +14,28 @@ stdenv.mkDerivation rec {
> [...]
> -    cp -v "libre-caslon-display-${version}-src/fonts/OTF/"*.otf $out/share/fonts/opentype/
> -    cp -v libre-caslon-text-${version}-src/README.md libre-caslon-text-${version}-src/FONTLOG.txt $out/share/doc/${pname}-${version}
> +  nativeBuildInputs = [ installFonts ];
> +
> +  postInstall = ''
> +    cp -v \
> +      libre-caslon-text-${finalAttrs.version}-src/README.md \
> +      libre-caslon-text-${finalAttrs.version}-src/FONTLOG.txt \

This is an existing issue, but it seems that `FONTLOG.txt` ends up with its executable mode bits set:

```console
$ ls -l result/share/doc/libre-caslon-1.002/
.r-xr-xr-x 5.0k root nixbld 1969-12-31 19:00 FONTLOG.txt
.r--r--r-- 3.6k root nixbld 1969-12-31 19:00 README.md
```
