From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.9.2 -> 2.10.0, update source
Date: Thu, 02 Jul 2026 03:54:09 +0000
Message-ID: <537648.rc3510360597@nixpkgs.nixlore.dev>
In-Reply-To: <537648.patch.489562d3b1e8@nixpkgs.nixlore.dev>
References: <537648@nixpkgs.nixlore.dev> <537648.patch.489562d3b1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537648#discussion_r3510360597
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
> @@ -31,7 +36,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    done
> +  '';
> +
> +  zigBuildFlags = [
> +    "--system"
> +    "zig-system-dir"
> +  ]
> +  ++ lib.optional pie "-Dpie=true";

`${finalAttrs.deps}` from `zig.fetchDeps` is the *already materialized* `ZIG_GLOBAL_CACHE_DIR/p` tree (see `pkgs/development/compilers/zig/fetcher.nix`), not a directory of `.tar.gz` archives. The current `postPatch` loop tries to `tar -xzf` each entry and then points `--system` at a manually-constructed directory, which is very likely to fail at build time. A simpler and established pattern in nixpkgs is to copy the `fetchDeps` output into `$ZIG_GLOBAL_CACHE_DIR/p` during `postConfigure` (after `zig`’s setup hook creates the cache dir), and then omit `--system` entirely.
