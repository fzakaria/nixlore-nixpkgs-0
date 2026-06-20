From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Sat, 20 Jun 2026 17:25:04 +0000
Message-ID: <533639.rc3447113714@nixpkgs.nixlore.dev>
In-Reply-To: <533639.r4538420305@nixpkgs.nixlore.dev>
References: <533639@nixpkgs.nixlore.dev> <533639.r4538420305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533639#discussion_r3447113714
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -48,8 +48,22 @@ let
> [...]
> +        # still eagerly initializes disabled benchmark artifacts, which probes the
> +        # native Darwin SDK and fails in the Nix sandbox with DarwinSdkNotFound.
> +        substituteInPlace "$ZIG_GLOBAL_CACHE_DIR"/p/ghostty-*/build.zig \
> +          --replace-fail '    const bench = try buildpkg.GhosttyBench.init(b, &deps);' '    if (config.emit_bench) {
> +          const bench = try buildpkg.GhosttyBench.init(b, &deps);' \
> +          --replace-fail '    if (config.emit_bench) bench.install();' '        bench.install();
> +      }'
> +    ''

The indentation looks a bit strange.
