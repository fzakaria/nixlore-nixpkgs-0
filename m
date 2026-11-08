From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfilezilla: 0.57.0 -> 0.58.0; fzssh: 1.4.0 -> 1.5.0; filezilla: support darwin
Date: Sun, 08 Nov 2026 02:33:18 +0000
Message-ID: <580451.rc4504683328@nixpkgs.nixlore.dev>
In-Reply-To: <580451.patch.361492bae748@nixpkgs.nixlore.dev>
References: <580451@nixpkgs.nixlore.dev> <580451.patch.361492bae748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580451#discussion_r4504683328
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
> @@ -57,19 +72,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
>      gappsWrapperArgs+=(
>        --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"
>      )
>    '';
>  
> +  passthru.updateScript = directoryListingUpdater { };

TIL
