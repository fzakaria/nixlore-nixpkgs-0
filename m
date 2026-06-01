From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: add gsettings-desktop-schemas and dconf
Date: Mon, 01 Jun 2026 08:26:34 +0000
Message-ID: <526660.rc3332708595@nixpkgs.nixlore.dev>
In-Reply-To: <526660.patch.e714aed6983b@nixpkgs.nixlore.dev>
References: <526660@nixpkgs.nixlore.dev> <526660.patch.e714aed6983b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526660#discussion_r3332708595
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -138,6 +142,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      '';
>  
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    wrapProgram $out/bin/yaak-app \
> +      --inherit-argv0 \
> +      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1 \
> +      --set-default WEBKIT_DISABLE_COMPOSITING_MODE 1
> +  '';

Adding a new `wrapProgram` in `postFixup` can become fragile if the package is (now or later) also wrapped via a GTK/GApps hook (which typically expects wrapper args rather than a second independent wrap step). If this derivation uses a GApps wrapping hook elsewhere in the file, prefer appending these environment defaults to the existing wrapper args (e.g., `gappsWrapperArgs`) so there’s a single, consistent wrapping mechanism.
