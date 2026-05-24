From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: migrate from bundled Electron to packaged
Date: Sun, 24 May 2026 20:08:23 +0000
Message-ID: <522724.rc3295234772@nixpkgs.nixlore.dev>
In-Reply-To: <522724.patch.4de08acc3d1a@nixpkgs.nixlore.dev>
References: <522724@nixpkgs.nixlore.dev> <522724.patch.4de08acc3d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522724#discussion_r3295234772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
> @@ -49,15 +50,15 @@ stdenvNoCC.mkDerivation {
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/
> -    cp -r bin $out/bin
> +    mkdir -p "$out/opt/chatzone-desktop" "$out/bin"
> +
> +    cp -r --no-preserve=mode "${appimageContents}/resources" "$out/opt/chatzone-desktop/"

I would prefer if we copy from the current directory and keep src unpacking.
