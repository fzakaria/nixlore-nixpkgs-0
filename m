From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: fix meta.mainProgram
Date: Thu, 13 Aug 2026 21:14:29 +0000
Message-ID: <497821.rc3779148217@nixpkgs.nixlore.dev>
In-Reply-To: <497821.patch.9dad9a4d3504@nixpkgs.nixlore.dev>
References: <497821@nixpkgs.nixlore.dev> <497821.patch.9dad9a4d3504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497821#discussion_r3779148217
X-GitHub-Login: pbsds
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

how is the `Exec` wrong if it originates from the `desktopItem` above?
