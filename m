From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Sat, 28 Mar 2026 11:35:30 +0000
Message-ID: <502650.rc3004733214@nixpkgs.nixlore.dev>
In-Reply-To: <502650.rc2980251636@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev> <502650.rc2980251636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r3004733214
X-GitHub-Login: jthulhu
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

I don't understand what it the point of using `finalAttrs.finalPackage.passthru.ui`, could you explain?  Also, is it ok if I write `let inherit (finalAttrs.finalPackage.passthru) ui; in` or I really have the write the whole thing at each place?
