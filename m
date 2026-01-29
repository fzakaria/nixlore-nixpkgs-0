From: "Reylak-dev" <Reylak-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phantom: install .desktop, fix mainProgram
Date: Thu, 29 Jan 2026 16:30:52 +0000
Message-ID: <484599.rc2742516540@nixpkgs.nixlore.dev>
In-Reply-To: <484599.rc2742469185@nixpkgs.nixlore.dev>
References: <484599@nixpkgs.nixlore.dev> <484599.rc2742469185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484599#discussion_r2742516540
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phantom/package.nix b/pkgs/by-name/ph/phantom/package.nix
> @@ -37,7 +37,11 @@ stdenv.mkDerivation {
>      runHook preInstall
>  
>      mkdir -p $out/bin
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/icons/hicolor/scalable/app
>      cp phantom-qt $out/bin
> +    cp $src/src/phantom-qt.desktop $out/share/applications
> +    cp $src/src/phantom.svg $out/share/icons/hicolor/scalable/app/phantom-qt.svg

I tried to do it without putting "$src/" but retrieves that the directory doesn't exist.
```
cp: cannot stat 'src/phantom-qt.desktop': No such file or directory
```
