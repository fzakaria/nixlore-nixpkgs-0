From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libglycin{,-gtk4}: fix cross compilation, enable strictDeps
Date: Fri, 29 May 2026 11:22:01 +0000
Message-ID: <523487.rc3323975709@nixpkgs.nixlore.dev>
In-Reply-To: <523487.patch.b0eee67a2112@nixpkgs.nixlore.dev>
References: <523487@nixpkgs.nixlore.dev> <523487.patch.b0eee67a2112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523487#discussion_r3323975709
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libglycin-gtk4/package.nix b/pkgs/by-name/li/libglycin-gtk4/package.nix
> @@ -79,13 +79,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
>    postFixup = ''
>      # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
>      moveToOutput "share/doc" "$devdoc"
>    '';
>  
> +  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;

I noticed these two evaluate to the same thing, I was wondering why did you choose each of these attributes here and there? Maybe it'd be worth explaining things in a comment anyway.
