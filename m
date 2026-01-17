From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sat, 17 Jan 2026 19:16:16 +0000
Message-ID: <480103.rc2701364256@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2700601248@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2700601248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2701364256
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,161 @@
> [...]
> -        --yes \
> -        --install-desktop-dir=$out/share/applications \
> -        --install-mime-dir=$out/share/mime \
> -        --install-icons-dir=$out/share/icons/hicolor \
> -        --no-bin-launcher \
> -        --no-remove"
> +  profile = lib.optionalString cudaSupport ''
> +    export LD_LIBRARY_PATH=${libtensorflow-gpu}/lib

 

> That sounds sensible to me. We don't want the same lib twice in the closure anyway.
> 
> Should just patch/patchelf the pixinsight package.

ok; it works fine; the only thing to keep in mind is that it's theoretically possible that removed libtensorflow-cpu files could be reintroduced to mutable runtime location by `PixInsightUpdater` at some point — but in guides for mutable distros ([Kubuntu](https://www.rc-astro.com/gpu-acceleration-for-ai-powered-tools/), [Mint](https://pixinsight.com/forum/index.php?threads/procedure-to-enable-gpu-acceleration-for-bxt-starnet-etc-within-linux-mint-with-a-supported-nvidia-graphics-card.23356/)) and [WSL](https://pixinsight.com/forum/index.php?threads/gpu-acceleration-under-wsl-ubuntu-22-04-and-1-8-9-2-1597.22711/) there is no mention of this being a possibility, so I guess pre-bundled libraries are updated only in major releases; well, it would be pretty bad for a development framework to potentially break people's modules with changing library versions like this
