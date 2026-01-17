From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sat, 17 Jan 2026 03:46:34 +0000
Message-ID: <480103.rc2700603289@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2698728803@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2698728803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2700603289
X-GitHub-Login: Atemu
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

Hm, no if it changes behaviour, I think we should prefer to make it work like you'd expect the upstream package to function OOTB and any such hacks for features not intended by upstream as options.
