From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maple-font: use installFonts
Date: Sun, 06 Sep 2026 23:36:44 +0000
Message-ID: <560629.rc3945647233@nixpkgs.nixlore.dev>
In-Reply-To: <560629.patch.ca1fd1045fad@nixpkgs.nixlore.dev>
References: <560629@nixpkgs.nixlore.dev> <560629.patch.ca1fd1045fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560629#discussion_r3945647233
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/maple-font/default.nix b/pkgs/data/fonts/maple-font/default.nix
> @@ -26,12 +28,12 @@ let
> [...]
> -        find . -name '*.woff2'  -exec install -Dt $out/share/fonts/woff2 {} \;
> -      '';
> +      nativeBuildInputs = [
> +        installFonts
> +        unzip
> +      ];
> +
> +      webfont = lib.optionalString (suffix == "Woff2") (placeholder "out");

personally I'd like an explanatory comment here, since manipulating the variables used by the hook is kind of non-obvious. cool trick though!
