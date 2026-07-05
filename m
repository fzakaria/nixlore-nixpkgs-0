From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cider-2: minor fixes and cleanup
Date: Sun, 05 Jul 2026 22:13:26 +0000
Message-ID: <538337.rc3525715275@nixpkgs.nixlore.dev>
In-Reply-To: <538337.rc3525617938@nixpkgs.nixlore.dev>
References: <538337@nixpkgs.nixlore.dev> <538337.rc3525617938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538337#discussion_r3525715275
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

Got it. You're right I was never a fan of this `rec` on top of that.
Done in ca34880817a1991ee42cfd50bfc44b670fc33894
