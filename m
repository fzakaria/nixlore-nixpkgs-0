From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Thu, 08 Oct 2026 23:47:32 +0000
Message-ID: <566925.rc4225275267@nixpkgs.nixlore.dev>
In-Reply-To: <566925.rc4204271936@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev> <566925.rc4204271936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#discussion_r4225275267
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

In daemon mode, codex stages executables mentioned in the package metadata into CODEX_HOME and then [requires](https://github.com/openai/codex/blob/d27764b82f7118f674371e6d6e76271d9d606edb/codex-rs/app-server-daemon/src/prepare_install.rs#L239) that running executable BYTES are the same as the one's that is copied. This breaks with wrapper.

Alternatively, we could patch the identity check in codex to not require the same identity for running executable. There may be more patching to do in their code. Injecting via a variable seemed more isolated.
