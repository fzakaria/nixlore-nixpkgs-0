From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluida-lv2: new package (FluidSynth as an LV2 plugin)
Date: Mon, 15 Dec 2025 20:56:05 +0000
Message-ID: <457790.rc2620822268@nixpkgs.nixlore.dev>
In-Reply-To: <457790.patch.eb4edbad3017@nixpkgs.nixlore.dev>
References: <457790@nixpkgs.nixlore.dev> <457790.patch.eb4edbad3017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457790#discussion_r2620822268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluida-lv2/package.nix b/pkgs/by-name/fl/fluida-lv2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  src-xputty = fetchFromGitHub {
> +    owner = "brummer10";
> +    repo = "libxputty";
> +    rev = "1627a221781d6e7f5a1ab7d4180c41debaed9094";
> +    hash = "sha256-0nBfY46GWPW1b/9/Y5fBexaQohyjomI0ZEjOVsZMo4c=";
> +  };

Should go in a `let in` block at the top, before `stdenv.mkDerivation`.
Also, add a comment explaining where to get the commit hash (in a `CMakeLists.txt`, somthing else)?
