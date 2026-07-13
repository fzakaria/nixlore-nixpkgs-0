From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: add gsettings-desktop-schemas and dconf
Date: Mon, 13 Jul 2026 21:01:51 +0000
Message-ID: <526660.rc3574122086@nixpkgs.nixlore.dev>
In-Reply-To: <526660.patch.e714aed6983b@nixpkgs.nixlore.dev>
References: <526660@nixpkgs.nixlore.dev> <526660.patch.e714aed6983b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526660#discussion_r3574122086
X-GitHub-Login: pbsds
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

a commit looking like

https://github.com/user-attachments/assets/39c82e14-eeb3-496d-8f9d-0c495cf29e32

is a straight up fabrication, and does not describe what this change is nor why it is needed. Please rewrite the commit to reflect what is fixed. Consider writing a comment as well
