From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-grotesk: init at 2.0.0
Date: Mon, 15 Jun 2026 06:08:44 +0000
Message-ID: <496845.rc3411342999@nixpkgs.nixlore.dev>
In-Reply-To: <496845.patch.64714414e410@nixpkgs.nixlore.dev>
References: <496845@nixpkgs.nixlore.dev> <496845.patch.64714414e410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496845#discussion_r3411342999
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-grotesk/package.nix b/pkgs/by-name/sp/space-grotesk/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-niwd5E3rJdGmoyIFdNcK5M9A9P2rCbpsyZCl7CDv7I8=";
> +    stripRoot = false;
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/fonts/opentype
> +    find . -type f \( -name "*.otf" -o -name "*.ttf" \) -exec cp -v {} $out/share/fonts/opentype/ \;

Please use [`installFonts`](https://nixos.org/manual/nixpkgs/unstable/#installfonts) instead, it should handle this out of the box without any arguments.
