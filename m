From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Sun, 29 Mar 2026 12:22:08 +0000
Message-ID: <502650.rc3006144205@nixpkgs.nixlore.dev>
In-Reply-To: <502650.rc2980251636@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev> <502650.rc2980251636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r3006144205
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
> @@ -2,37 +2,93 @@
> [...]
> +        runHook postBuild
> +      '';
> +
> +      installPhase = ''
> +        runHook preInstall
> +
> +        mkdir -p "$out"
> +        cp -r '${ui.pnpmRoot}/${ui.distRoot}' "$out"

> I don't see any problems. You can always ignore space when viewing diff.

It still comes out pretty ugly, and I don't think that typing `finalAttrs.finalPackage.passthru.ui` v.s `ui` in roughly 4 lines is worth the indentation penalty. However I'm not a maintainer of this package, so I will not put this as a blocker.

> Whether to use `finalAttrs.finalPackage.passthru` or `finalAttrs.passthru` is a separate question.

That's true, and sorry for being implicit about it too. I think that using `finalAttrs.finalPackage.passthru` is slightly more correct but this too shouldn't be a blocker.
