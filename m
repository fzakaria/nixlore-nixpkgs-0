From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: fix un-findable .desktop file
Date: Tue, 24 Mar 2026 17:56:20 +0000
Message-ID: <502014.rc2983355677@nixpkgs.nixlore.dev>
In-Reply-To: <502014.patch.356ee9197f29@nixpkgs.nixlore.dev>
References: <502014@nixpkgs.nixlore.dev> <502014.patch.356ee9197f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502014#discussion_r2983355677
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
> @@ -62,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace $out/usr/share/applications/WebullDesktop.desktop \
>        --replace-fail Categories=Utiltity Categories=Finance
>  
> +    # Fix un-findable .desktop file (Address nixpkgs issue #484730)
> +    mv $out/usr/share $out/

You can link it instead, so it doesn't break anything.
