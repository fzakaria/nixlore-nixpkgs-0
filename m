From: "fauxmight" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: fix un-findable .desktop file
Date: Sat, 11 Apr 2026 01:57:35 +0000
Message-ID: <502014.rc3067381666@nixpkgs.nixlore.dev>
In-Reply-To: <502014.rc3066844388@nixpkgs.nixlore.dev>
References: <502014@nixpkgs.nixlore.dev> <502014.rc3066844388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502014#discussion_r3067381666
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
> @@ -60,7 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir $out/bin
>      ln -s $out/usr/local/WebullDesktop/WebullDesktop $out/bin/webull-desktop
>      substituteInPlace $out/usr/share/applications/WebullDesktop.desktop \
> -      --replace-fail Categories=Utiltity Categories=Finance
> +      --replace-fail Categories=Utiltity Categories=Finance \
> +      --replace-fail "Exec=/usr/local/WebullDesktop/WebullDesktop" "Exec=$out/bin/webull-desktop" \

@pbsds I appreciate the clear explanation and have addressed this in the manner suggested.
