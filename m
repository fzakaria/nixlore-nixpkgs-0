From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: fix meta.mainProgram
Date: Sat, 15 Aug 2026 12:34:11 +0000
Message-ID: <497821.rc3789362410@nixpkgs.nixlore.dev>
In-Reply-To: <497821.rc3779148217@nixpkgs.nixlore.dev>
References: <497821@nixpkgs.nixlore.dev> <497821.rc3779148217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497821#discussion_r3789362410
X-GitHub-Login: Tarinaky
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

There's another, unrelated, package in nixpkgs called Lychee. So this had to be LycheeSlicer to differentiate it.
