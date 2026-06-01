From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: add gsettings-desktop-schemas and dconf
Date: Mon, 01 Jun 2026 08:26:34 +0000
Message-ID: <526660.rc3332708610@nixpkgs.nixlore.dev>
In-Reply-To: <526660.patch.e714aed6983b@nixpkgs.nixlore.dev>
References: <526660@nixpkgs.nixlore.dev> <526660.patch.e714aed6983b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526660#discussion_r3332708610
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -138,6 +142,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        popd
>      '';
>  
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    wrapProgram $out/bin/yaak-app \
> +      --inherit-argv0 \
> +      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1 \
> +      --set-default WEBKIT_DISABLE_COMPOSITING_MODE 1

Disabling the DMA-BUF renderer and compositing mode can have noticeable rendering/performance/feature implications for WebKitGTK apps. Please add a short inline comment explaining the symptom this addresses (and ideally link an upstream issue/bug report) so future maintainers understand why these defaults are set and when it’s safe to remove or adjust them.
