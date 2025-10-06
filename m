From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ntrviewer-hr: init at 0.3.5.6
Date: Mon, 06 Oct 2025 19:29:23 +0000
Message-ID: <440787.rc2408136916@nixpkgs.nixlore.dev>
In-Reply-To: <440787.patch.79776597f666@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev> <440787.patch.79776597f666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787#discussion_r2408136916
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntrviewer-hr/package.nix b/pkgs/by-name/nt/ntrviewer-hr/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    gitAnime4k = fetchFromGitHub {
> +      owner = "bloc97";
> +      repo = "Anime4K";
> +      rev = "7684e9586f8dcc738af08a1cdceb024cc184f426";
> +      sha256 = "sha256-F5/n/KmJ7iOiI0qcpwX6q8zvF4ACv6zcJTOxcAv6HSE=";
> +    };
> +  };

Any reason why `version` and `src` are defined here instead of inside `mkDerivation`? 

`gitAnime4k` could also be put next to `src`, but I'm wondering if it's necessary at all since nixpkgs provides an `anime4k` package. If there's something wrong with it you should probably make a PR to fix the package instead of fetching it again here - feel free to request me for review in that one if you do.

From a glance the nixpkgs package seems to copy all .glsl files directly into $out, while upstream has them organized into separate `Deblur`/`Denoise`/etc dirs.
