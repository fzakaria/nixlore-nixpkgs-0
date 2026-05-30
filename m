From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libglycin{,-gtk4}: fix cross compilation, enable strictDeps
Date: Sat, 30 May 2026 19:55:41 +0000
Message-ID: <523487.rc3329229314@nixpkgs.nixlore.dev>
In-Reply-To: <523487.rc3323975709@nixpkgs.nixlore.dev>
References: <523487@nixpkgs.nixlore.dev> <523487.rc3323975709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523487#discussion_r3329229314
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

Maybe it'd be better to consult directly `lib/systems/default.nix`:

https://github.com/NixOS/nixpkgs/blob/0fc40f131093260574e4b30a5b52c1716b2dc569/lib/systems/default.nix#L536-L545
