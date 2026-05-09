From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Sat, 09 May 2026 16:17:49 +0000
Message-ID: <513484.rc3213416232@nixpkgs.nixlore.dev>
In-Reply-To: <513484.rc3209752726@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.rc3209752726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3213416232
X-GitHub-Login: maxbrunet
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

I mentioned it in the issue (https://github.com/NixOS/nixpkgs/issues/411189#issuecomment-4320648609), it is to avoid mass rebuild and the scope of this PR blowing up into other applications, but if the fixes look good and do not cause problems for other dependents, happy to have that moved into the lib packages themselves
