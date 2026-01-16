From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 15:02:46 +0000
Message-ID: <480103.rc2698859108@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2698728803@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2698728803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2698859108
X-GitHub-Login: kulczwoj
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

No problem, i can switch it to default `false`, as this behavior is something unique among `nixpkgs` — unfortunately PixInsight hardcodes this behavior of all main installation, self-updates and plugins going to `/opt/PixInsight` and there is no way to change it.

I originally set default `true`, because `false` makes some basic built-in functionality broken (PixInsightUpdater will always fail with `read-only` filesystem error — during self-update attempt or plugin installation), so it can be confusing for non-technical end users who just want to use the app. I can compensate partially with info about it in `longDescription` or better comment

So it's the question, which is more important to deliver by default — app functionality or runtime immutability of base files.
