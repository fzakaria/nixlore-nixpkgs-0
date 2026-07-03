From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: fix Darwin builds
Date: Fri, 03 Jul 2026 01:03:31 +0000
Message-ID: <536015.rc3516854693@nixpkgs.nixlore.dev>
In-Reply-To: <536015.rc3516732530@nixpkgs.nixlore.dev>
References: <536015@nixpkgs.nixlore.dev> <536015.rc3516732530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536015#discussion_r3516854693
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -28,7 +45,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  nativeBuildInputs = [ zig_0_15.hook ];
> +  nativeBuildInputs = [
> +    zig_0_15.hook
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    cctools
> +    darwinXcodeSelect

It actually does! Thanks for the remark, I will replace the custom code with `xcbuild`.
