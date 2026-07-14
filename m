From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: use cargo-tauri.hook for Darwin .app bundle
Date: Tue, 14 Jul 2026 18:40:32 +0000
Message-ID: <541721.rc3581716768@nixpkgs.nixlore.dev>
In-Reply-To: <541721.patch.444b773f1c42@nixpkgs.nixlore.dev>
References: <541721@nixpkgs.nixlore.dev> <541721.patch.444b773f1c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541721#discussion_r3581716768
X-GitHub-Login: imcvampire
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

How about other unix platforms?
