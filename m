From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Mon, 26 Oct 2026 21:30:34 +0000
Message-ID: <495715.rc4382721700@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc4378984571@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc4378984571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r4382721700
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helvetica-neue-lt-std/package.nix b/pkgs/by-name/he/helvetica-neue-lt-std/package.nix
> @@ -14,12 +15,10 @@ stdenvNoCC.mkDerivation {
> [...]
> -    runHook preInstall
> +  nativeBuildInputs = [ installFonts ];
>  
> -    install -Dm644 'Helvetica Neue LT Std'/*.otf -t $out/share/fonts/opentype
> -
> -    runHook postInstall
> +  preInstall = ''
> +    rm -r __MACOSX

The `__MACOSX` directory has 51 AppleDouble files named `._*.otf`, which `installFonts` would install as fonts, so the `rm` stays.  I added a comment explaining it.
