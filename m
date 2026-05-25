From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: migrate from bundled Electron to packaged
Date: Mon, 25 May 2026 19:07:00 +0000
Message-ID: <522724.rc3299620715@nixpkgs.nixlore.dev>
In-Reply-To: <522724.rc3295234772@nixpkgs.nixlore.dev>
References: <522724@nixpkgs.nixlore.dev> <522724.rc3295234772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522724#discussion_r3299620715
X-GitHub-Login: JarvisCraft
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

Fair point, done

I've also migrated the package to `finalAttrs` now that it does not need reused local var.
