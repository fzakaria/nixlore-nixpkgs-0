From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 14:35:11 +0000
Message-ID: <480103.rc2698749872@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2698728803@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2698728803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2698749872
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,181 @@
> [...]
> +  pixinsight,
> +  config,
> +  cudaSupport ? config.cudaSupport,
> +
> +  # Enable self-updates and support plugins
> +  # `true`: run PixInsight from mutable location `~/.local/share/pixinsight`
> +  # `false`: run PixInsight using immutable installation files from `/nix/store`
> +  enableUpdates ? true,

All store paths are reproducible. It's the location in the home that is not reproducible, which is fine. Yet, I would also prefer to have `false` as default.
