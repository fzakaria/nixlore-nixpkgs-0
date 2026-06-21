From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Sun, 21 Jun 2026 03:43:33 +0000
Message-ID: <533639.rc3447863898@nixpkgs.nixlore.dev>
In-Reply-To: <533639.rc3447113714@nixpkgs.nixlore.dev>
References: <533639@nixpkgs.nixlore.dev> <533639.rc3447113714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533639#discussion_r3447863898
X-GitHub-Login: Vonfry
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

~~The diff looks fine except the indentation. But it must be fixed by upstream (ghostty) instead of nixpkgs. Are there any existing PR or issue on it?~~
