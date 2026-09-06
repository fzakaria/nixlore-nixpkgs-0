From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weather-icons: use installFonts
Date: Sun, 06 Sep 2026 19:46:06 +0000
Message-ID: <560637.rc3945066660@nixpkgs.nixlore.dev>
In-Reply-To: <560637.patch.41092cbebb4f@nixpkgs.nixlore.dev>
References: <560637@nixpkgs.nixlore.dev> <560637.patch.41092cbebb4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560637#discussion_r3945066660
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weather-icons/package.nix b/pkgs/by-name/we/weather-icons/package.nix
> @@ -13,13 +14,11 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    installFonts
> +  ];
>  
> -    install -Dm644 _docs/font-source/weathericons-regular.otf -t $out/share/fonts/opentype
> -
> -    runHook postInstall
> -  '';
> +  preInstall = "cd ./_docs/font-source";

We have a specific attribute for changing the source dir, would recommend using that instead
```suggestion
  sourceRoot = "${src.name}/_docs/font-source";
```
