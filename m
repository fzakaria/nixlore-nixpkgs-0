From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-awesome: use installFonts
Date: Sun, 06 Sep 2026 20:11:12 +0000
Message-ID: <560619.rc3945138843@nixpkgs.nixlore.dev>
In-Reply-To: <560619.patch.7585015a0f80@nixpkgs.nixlore.dev>
References: <560619@nixpkgs.nixlore.dev> <560619.patch.7585015a0f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560619#discussion_r3945138843
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
> @@ -20,13 +21,10 @@ let
> [...]
> +      nativeBuildInputs = [ installFonts ];
> +      dontInstallWebfonts = true;
>  
> -        install -m444 -Dt $out/share/fonts/opentype {fonts,otfs}/*.otf
> -
> -        runHook postInstall
> -      '';
> +      preInstall = ''cd "fonts" || cd "otfs"'';

Why `cd fonts` could be failing ? Honestly, I don't really like this kind of bash constructions.
