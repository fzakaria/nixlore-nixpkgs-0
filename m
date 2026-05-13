From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Wed, 13 May 2026 19:21:03 +0000
Message-ID: <513484.rc3236873171@nixpkgs.nixlore.dev>
In-Reply-To: <513484.rc3209752726@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.rc3209752726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3236873171
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -81,6 +83,40 @@ let
> [...]
> +      libfyaml.overrideAttrs (previousAttrs: {
> +        postInstall = (previousAttrs.postInstall or "") + ''
> +          substituteInPlace "$dev/lib/pkgconfig/libfyaml.pc" \
> +            --replace-fail " none required" ""
> +        '';
> +      })
> +    else
> +      libfyaml;

This is now fixed in #515614, of course it will take time to propagate to `master`, but we should remove it here in any case.
