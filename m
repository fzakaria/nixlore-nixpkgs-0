From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Wed, 07 Oct 2026 07:38:55 +0000
Message-ID: <566925.rc4204289752@nixpkgs.nixlore.dev>
In-Reply-To: <566925.rc4204271936@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev> <566925.rc4204271936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#discussion_r4204289752
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -103,8 +177,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      );
> +    NIX_CODEX_PACKAGE_LINK_ROOTS = lib.concatStringsSep ":" (
> +      [ (toString (lib.getBin ripgrep)) ]
> +      ++ lib.optionals stdenv.hostPlatform.isLinux [ (toString (lib.getBin bubblewrap)) ]
> +      ++ lib.optionals voiceSupport (map toString voiceRuntimeRoots)
> +    );
> +    NIX_CODEX_PS = lib.getExe ps;
>      RUSTY_V8_ARCHIVE = librusty_v8;

at least `ps` and `rg` would be. I didn't have a look at the voice support stuff.
