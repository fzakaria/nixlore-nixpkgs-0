From: "kenis0225" <kenis0225@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: use cargo-tauri.hook for Darwin .app bundle
Date: Wed, 15 Jul 2026 02:44:25 +0000
Message-ID: <541721.rc3584117256@nixpkgs.nixlore.dev>
In-Reply-To: <541721.rc3581710257@nixpkgs.nixlore.dev>
References: <541721@nixpkgs.nixlore.dev> <541721.rc3581710257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541721#discussion_r3584117256
X-GitHub-Login: kenis0225
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -60,18 +71,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    moreutils
>      nodejs
>      pnpmConfigHook
>      pnpm_10
>    ]
> -  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
> -    copyDesktopItems
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [

Good point — I checked upstream again: they only support Windows / macOS / Linux (see the platform badge and release assets). Other *nix platforms aren't supported, so leaving these as `isLinux` is intentional (GTK/WebKit stack).

I'll also tighten `meta.platforms` from `lib.platforms.unix` to `lib.platforms.linux ++ lib.platforms.darwin` to match.
