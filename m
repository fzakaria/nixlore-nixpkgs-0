From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stats: fix app bundle signing; 2.12.7 -> 3.0.3
Date: Tue, 16 Jun 2026 17:42:24 +0000
Message-ID: <529479.rc3422813975@nixpkgs.nixlore.dev>
In-Reply-To: <529479.patch.fc4dd33f627b@nixpkgs.nixlore.dev>
References: <529479@nixpkgs.nixlore.dev> <529479.patch.fc4dd33f627b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529479#discussion_r3422813975
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -333,6 +331,12 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  postFixup = ''
> +    # Stats is an app bundle with nested frameworks, so sign the bundle to
> +    # generate sealed resources instead of signing only the Mach-O files

Consider moving comments  out of nix strings to prevent unnecessary hash changes when rewording them.
