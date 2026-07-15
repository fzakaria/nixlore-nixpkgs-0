From: "kenis0225" <kenis0225@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: use cargo-tauri.hook for Darwin .app bundle
Date: Wed, 15 Jul 2026 02:44:27 +0000
Message-ID: <541721.rc3584117342@nixpkgs.nixlore.dev>
In-Reply-To: <541721.rc3581716768@nixpkgs.nixlore.dev>
References: <541721@nixpkgs.nixlore.dev> <541721.rc3581716768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541721#discussion_r3584117342
X-GitHub-Login: kenis0225
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -60,18 +71,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      wrapGAppsHook3
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    makeBinaryWrapper
>    ];
>  
> -  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [

Same as above — upstream is Linux/macOS/Windows only, so these Linux-specific buildInputs stay gated on `isLinux`. I'll update `meta.platforms` accordingly.
