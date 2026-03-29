From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Sun, 29 Mar 2026 16:38:10 +0000
Message-ID: <502650.rc3006436813@nixpkgs.nixlore.dev>
In-Reply-To: <502650.rc2980251636@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev> <502650.rc2980251636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r3006436813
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

I have changed `finalAttrs.passthru` to `finalAttrs.finalPackage.passthru`, I don't know the difference so i'll trust you.  About whether to inline `ui`, it seems to be that it's easier to change between, say, `finalAttrs.passthru` and `finalAttrs.finalPackage.passthru` if `ui` is bound in a let, rather than repeated.  However, if, as I maintain this package, spaces in diff turn out to be a problem, I'll think about your suggestion.
