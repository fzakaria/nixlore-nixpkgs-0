From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Sat, 28 Mar 2026 11:57:47 +0000
Message-ID: <502650.rc3004751869@nixpkgs.nixlore.dev>
In-Reply-To: <502650.rc2980251636@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev> <502650.rc2980251636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r3004751869
X-GitHub-Login: Prince213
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

I don't see any problems.  You can always ignore space when viewing diff.

Whether to use `finalAttrs.finalPackage.passthru` or `finalAttrs.passthru` is a separate question.
