From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sat, 17 Jan 2026 16:11:14 +0000
Message-ID: <480103.rc2701250530@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2698728803@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2698728803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2701250530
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

> I think we should prefer to make it work like you'd expect the upstream package to function OOTB

That was my way of thinking when is set default `true`, as self-updates and plugin management by PixInsightUpdater are built-in functionality of PixInsight, much like e.g. Steam self-updates; the difference is that Steam doesn't require installing them in same location as base installation.

Plus (see [FAQ 1.1, 1.4](https://www.pixinsight.com/faq/index.html) PixInsight is also a development framework for external modules (plugins are just 3rd party PixInsight modules), which again requires mutable runtime environment. So it's analogical to e.g. installing Rust via `rustup` (but with extra requirement of deploying immutable installation to mutable location for runtime)

---
I think that providing native functionality (i.e. expected behavior) of upstream package OOTB by default is better from end-user perspective, especially for new-to-Nix/NixOS users and non-technical users that just want to use Nix/NixOS.

So given this and @Atemu feedback, and if you don't mind it @sheepforce @SuperSandro2000, I'll leave `true` as default, but provide better explanation in comment.
