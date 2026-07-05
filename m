From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cider-2: minor fixes and cleanup
Date: Sun, 05 Jul 2026 22:01:07 +0000
Message-ID: <538337.rc3525700332@nixpkgs.nixlore.dev>
In-Reply-To: <538337.rc3525617938@nixpkgs.nixlore.dev>
References: <538337@nixpkgs.nixlore.dev> <538337.rc3525617938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538337#discussion_r3525700332
X-GitHub-Login: pancaek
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

my point is that none of these instances should be used, i just grabbed one particular instance to place the comment on. we could be renaming the binary to any name for avoiding this
