From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Fri, 09 Oct 2026 00:17:05 +0000
Message-ID: <566925.rc4225434551@nixpkgs.nixlore.dev>
In-Reply-To: <566925.rc4204271936@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev> <566925.rc4204271936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#discussion_r4225434551
X-GitHub-Login: booxter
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

Actually, let me try `replaceVars` approach, maybe it will be slightly less ugly.
