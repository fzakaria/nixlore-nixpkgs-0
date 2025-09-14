From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: small refactor
Date: Sun, 14 Sep 2025 15:25:46 +0000
Message-ID: <437595.rc2347391172@nixpkgs.nixlore.dev>
In-Reply-To: <437595.patch.9192040894ca@nixpkgs.nixlore.dev>
References: <437595@nixpkgs.nixlore.dev> <437595.patch.9192040894ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437595#discussion_r2347391172
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -9,16 +9,17 @@
> [...]
> -    rev = "n${version}";
> +  source ? fetchFromGitea {
> +    domain = "code.ffmpeg.org";
> +    owner = "FFmpeg";
> +    repo = "FFmpeg";
> +    tag = "n${version}";
>      inherit hash;
>    },

Is this actually the new upstream canonical source? My understanding was that that are accepting contributions via Forgejo now, but that it wasn’t yet the sole repository.

It probably doesn’t matter either way, anyway; my only worry is whether they’re expecting the Forgejo tarball fetch path here to be load‐bearing infrastructure.
