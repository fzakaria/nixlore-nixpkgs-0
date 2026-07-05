From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cider-2: minor fixes and cleanup
Date: Sun, 05 Jul 2026 21:54:31 +0000
Message-ID: <538337.rc3525692407@nixpkgs.nixlore.dev>
In-Reply-To: <538337.rc3525617938@nixpkgs.nixlore.dev>
References: <538337@nixpkgs.nixlore.dev> <538337.rc3525617938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538337#discussion_r3525692407
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
> @@ -56,29 +55,18 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
> +  postFixup = ''
>      mv $out/share/applications/cider.desktop $out/share/applications/${pname}.desktop
>      substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace-warn 'Exec=cider' 'Exec=${pname}' \
> -      --replace-warn 'Exec=/usr/lib/cider/Cider' 'Exec=${pname}'
> +      --replace-fail 'Exec=cider' "Exec=$out/bin/${pname}"

Fair about the absolute path, done in [e8136f3..50e8078](https://github.com/NixOS/nixpkgs/compare/e8136f36d874d41919a101888c100ace4fd0b97e..50e8078611e5ee6146ee08fc6e4da7a15406e42b)

I have to push back on the hardcoded string in this case though due to `makeWrapper ... $out/bin/${pname}` a few lines above[^1].

[^1]: For context, this package renames the executable to avoid conflicting with `cider`, the v1 of this same music player that is still in nixpkgs.
