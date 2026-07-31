From: "barrelful" <barrelful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 2.10.1 -> 2.14.2
Date: Fri, 31 Jul 2026 12:46:15 +0000
Message-ID: <547458.rc3690506982@nixpkgs.nixlore.dev>
In-Reply-To: <547458.rc3690043656@nixpkgs.nixlore.dev>
References: <547458@nixpkgs.nixlore.dev> <547458.rc3690043656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547458#discussion_r3690506982
X-GitHub-Login: barrelful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -132,15 +200,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postBuild = lib.optionalString (!isDesktopVariant) patchJpdfium;
> +
> +  preCheck = ''
> +    # Nix exposes its target platform as `system`; Spring interprets this as
> +    # the application's nested `system` configuration object.
> +    unset system
> +  '';
> +

Thanks, fixed in e57e94177f71. I replaced the preCheck unset with __structuredAttrs = true. I also confirmed that system is absent from the evaluated derivation environment and rebuilt both stirling-pdf and stirling-pdf-desktop successfully.
