From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 12:04:53 +0000
Message-ID: <437976.rc2309990509@nixpkgs.nixlore.dev>
In-Reply-To: <437976.r3168479041@nixpkgs.nixlore.dev>
References: <437976@nixpkgs.nixlore.dev> <437976.r3168479041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437976#discussion_r2309990509
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = with pkgs; [
> +    pkg-config
> +    alsa-lib.dev
> +  ];
> +  preBuild = ''
> +    export PKG_CONFIG_PATH=''${PKG_CONFIG_PATH}:${pkgs.alsa-lib.dev.outPath}/lib/pkgconfig
> +  '';

normally this should already be solved by adding alsa-lib to `buildInputs`
```suggestion
```
(but, please, test before applying)
