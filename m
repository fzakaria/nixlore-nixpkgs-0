From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm_1_9: init at 1.9.0-pre
Date: Thu, 12 Feb 2026 14:54:17 +0000
Message-ID: <489809.rc2799350006@nixpkgs.nixlore.dev>
In-Reply-To: <489809.patch.c6bfb50774d0@nixpkgs.nixlore.dev>
References: <489809@nixpkgs.nixlore.dev> <489809.patch.c6bfb50774d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489809#discussion_r2799350006
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/generic.nix b/pkgs/servers/kanidm/generic.nix
> @@ -85,11 +85,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      in
>      ''
>        cp ${format profile} libs/profiles/${finalAttrs.env.KANIDM_BUILD_PROFILE}.toml
>        substituteInPlace libs/profiles/${finalAttrs.env.KANIDM_BUILD_PROFILE}.toml --replace-fail '@htmx_ui_pkg_path@' "$out/ui/hpkg"
> +    ''
> +    + lib.optionalString (lib.versionAtLeast finalAttrs.version "1.9") ''
> +      substituteInPlace Cargo.toml \
> +        --replace-fail 'rust-version = "1.93"' 'rust-version = "1.91"'

Loosened to 1.91 so we can backport.
