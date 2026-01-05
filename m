From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: fix cross build for windows platforms
Date: Mon, 05 Jan 2026 15:44:53 +0000
Message-ID: <476283.rc2661944026@nixpkgs.nixlore.dev>
In-Reply-To: <476283.rc2661893045@nixpkgs.nixlore.dev>
References: <476283@nixpkgs.nixlore.dev> <476283.rc2661893045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476283#discussion_r2661944026
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -51,14 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
>    buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW libgnurx;
>  
>    # https://bugs.astron.com/view.php?id=382
>    doCheck = !stdenv.buildPlatform.isMusl;
>  
> -  makeFlags = lib.optional stdenv.hostPlatform.isWindows "FILE_COMPILE=file";
> +  makeFlags = lib.optional (

Done
