From: "zhjie" <zhjie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Sun, 21 Jun 2026 04:32:07 +0000
Message-ID: <533639.rc3447908776@nixpkgs.nixlore.dev>
In-Reply-To: <533639.rc3447113714@nixpkgs.nixlore.dev>
References: <533639@nixpkgs.nixlore.dev> <533639.rc3447113714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533639#discussion_r3447908776
X-GitHub-Login: zhjie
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

Thanks for the review!

Regarding the Ghostty benchmark patch:

Yes, this is indeed an upstream issue in Ghostty (where the build eagerly initializes benchmark tools and fails with `DarwinSdkNotFound` in the Nix sandbox when macOS SDK headers aren't available). Since we are packaging this downstream and Ghostel depends on this specific revision of Ghostty, we added this `substituteInPlace` as a temporary workaround so macOS users can successfully build this package in the Nix sandbox.

Once this gets resolved in Ghostty upstream and Ghostel bumps its dependency, we can clean up this workaround.

Regarding the indentation:

I have fixed the indentation to match the original 6 spaces to keep the diff clean. The commit has been amended and force-pushed.
