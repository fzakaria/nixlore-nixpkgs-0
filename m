From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickup: 3.5.185 -> 3.5.262
Date: Wed, 12 Aug 2026 01:23:15 +0000
Message-ID: <547565.rc3762933983@nixpkgs.nixlore.dev>
In-Reply-To: <547565.patch.86ddb6e2f2ef@nixpkgs.nixlore.dev>
References: <547565@nixpkgs.nixlore.dev> <547565.patch.86ddb6e2f2ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547565#discussion_r3762933983
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
> @@ -46,9 +50,10 @@ stdenvNoCC.mkDerivation {
>  
>      install -m 444 -D ${appimageContents}/desktop.desktop $out/share/applications/clickup.desktop
>  
> -    substituteInPlace $out/share/applications/clickup.desktop \
> -      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=clickup' \
> -      --replace-fail 'Icon=desktop' 'Icon=clickup'
> +    desktop-file-edit \
> +      --set-key=Exec --set-value=clickup \

It's not a new problem, but looks like we unnecessarily drop %U here, so URI handler won't work?
