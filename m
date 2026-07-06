From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-procps: fix for darwin
Date: Mon, 06 Jul 2026 19:03:50 +0000
Message-ID: <538839.rc3531411344@nixpkgs.nixlore.dev>
In-Reply-To: <538839.patch.6d28359b72ee@nixpkgs.nixlore.dev>
References: <538839@nixpkgs.nixlore.dev> <538839.patch.6d28359b72ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538839#discussion_r3531411344
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-procps/package.nix b/pkgs/by-name/uu/uutils-procps/package.nix
> @@ -28,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      writableTmpDirAsHomeHook
>    ];
>  
> -  buildInputs = [ systemdLibs ];
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];

`lib.meta.availableOn stdenv.hostPlatform systemdLibs` would be better
