From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] steelix: fix themes and grammars not being packaged
Date: Wed, 03 Jun 2026 17:18:48 +0000
Message-ID: <524953.rc3350529516@nixpkgs.nixlore.dev>
In-Reply-To: <524953.r4420994851@nixpkgs.nixlore.dev>
References: <524953@nixpkgs.nixlore.dev> <524953.r4420994851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524953#discussion_r3350529516
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
> @@ -34,15 +34,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    postInstall = ''
>      installShellCompletion contrib/completion/hx.{bash,fish,zsh}
> -    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
> +    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps,runtime}
>      cp contrib/Helix.desktop $out/share/applications
>      cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
> -    wrapProgram $out/bin/hx --set HELIX_RUNTIME "${helix.runtime}"

Answering https://github.com/NixOS/nixpkgs/pull/527139#issuecomment-4605042564

> Currently the grammars, themes, and queries are not being packaged, so syntax highlighting and themes are not working for users.

The helix runtime (which includes grammars, queries and also themes perhaps now?) was already used here, indeed syntax highlighting works already.
Arguably we may want to not use the same runtime from the `helix` derivation, because it's built starting from the latest released version on nixpkgs which is old compared to the steelix fork (which is usually a few commits behind the base branch). This means that, as packaged now, this steelix build is not supporting languages which have been added after the latest release, nevertheless the steelix fork should support them.
