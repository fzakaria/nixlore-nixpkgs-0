From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: fix meta.mainProgram
Date: Sat, 15 Aug 2026 09:22:19 +0000
Message-ID: <497821.rc3789061161@nixpkgs.nixlore.dev>
In-Reply-To: <497821.rc3779148217@nixpkgs.nixlore.dev>
References: <497821@nixpkgs.nixlore.dev> <497821.rc3779148217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497821#discussion_r3789061161
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
> @@ -41,6 +41,11 @@ appimageTools.wrapType2 {
>      install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
>    '';
>  
> +  postPatch = ''
> +    substituteInPlace "$out/share/applications/Lychee Slicer.desktop" \
> +      --replace-fail "Exec=lychee" "Exec=lycheeslicer"

it seems like the upstream name is lychee but in nixpkgs its always been lycheeslicer it seems, lile i said this fixed it im not sure if it was always broken or if it was broken at some later point
