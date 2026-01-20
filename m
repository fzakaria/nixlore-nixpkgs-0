From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: fix darwin
Date: Tue, 20 Jan 2026 04:55:31 +0000
Message-ID: <481849.rc2706755826@nixpkgs.nixlore.dev>
In-Reply-To: <481849.patch.92597f9ed628@nixpkgs.nixlore.dev>
References: <481849@nixpkgs.nixlore.dev> <481849.patch.92597f9ed628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481849#discussion_r2706755826
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
> @@ -47,6 +47,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  postPatch =
> +    if stdenvNoCC.hostPlatform.isDarwin then
> +      ''
> +        substituteInPlace ./_scripts/build.js --replace-fail "targets = Platform.MAC.createTarget(['DMG', 'zip', '7z'], arch)" "targets = Platform.MAC.createTarget(['dir'], arch)"

This might be more readable as a separate .patch file.
