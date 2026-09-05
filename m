From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertine: use installFonts
Date: Sat, 05 Sep 2026 23:19:01 +0000
Message-ID: <560340.rc3942368033@nixpkgs.nixlore.dev>
In-Reply-To: <560340.rc3942267387@nixpkgs.nixlore.dev>
References: <560340@nixpkgs.nixlore.dev> <560340.rc3942267387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560340#discussion_r3942368033
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libertine/package.nix b/pkgs/by-name/li/libertine/package.nix
> @@ -40,14 +45,12 @@ stdenv.mkDerivation {
> [...]
> -    runHook postInstall
> +  postInstall = ''
> +    installFont otf $out/share/fonts/opentype/public
> +    installFont ttf $out/share/fonts/truetype/public
> +    installFont pfb $out/share/fonts/type1/public
> +    installFont enc $out/share/texmf/fonts/enc
> +    installFont map $out/share/texmf/fonts/map
>    '';

Currently [installFonts](https://github.com/NixOS/nixpkgs/pull/484477/changes#diff-2a4cb02d263d9bf105a764dffac2775ad88a8ec20243dad6eb57d0d20ca4ad14) moves fonts to more generic directories, `$out/share/fonts/opentype/` instead of `$out/share/fonts/opentype/public` for example. 

To preserve the original behavior we need to specify the directories as well as adding `dontInstallFonts = true;` to stop the automatic behavior of the hook.
