From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Sun, 29 Mar 2026 11:37:59 +0000
Message-ID: <504660.rc3006066424@nixpkgs.nixlore.dev>
In-Reply-To: <504660.rc3006022759@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev> <504660.rc3006022759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#discussion_r3006066424
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      ghostscript
> +      fontconfig
> +    ]
> +    ++ runtimeExecDeps;
> +
> +  env.FONTCONFIG_FILE = makeFontsConf {
> +    fontDirectories = [ dejavu_fonts ];
> +  };

Solved by switching from `pkgs.imagemagick` to `pkgs.imagemagickBig`, which is apparently needed for test rendering as used in the tests.
