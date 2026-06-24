From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: keep denort in a separate output
Date: Wed, 24 Jun 2026 18:57:09 +0000
Message-ID: <534873.rc3469535335@nixpkgs.nixlore.dev>
In-Reply-To: <534873.rc3466699464@nixpkgs.nixlore.dev>
References: <534873@nixpkgs.nixlore.dev> <534873.rc3466699464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534873#discussion_r3469535335
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -225,7 +232,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    '';
>  
>    postInstall = ''
> -    # Remove non-essential binaries like denort and test_server
> +    mkdir -p "$denort/bin"
> +    mv "$out/bin/denort" "$denort/bin/"

done
