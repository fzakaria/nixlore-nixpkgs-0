From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-pdf-sign: build from source
Date: Fri, 28 Nov 2025 21:47:56 +0000
Message-ID: <466064.rc2572574419@nixpkgs.nixlore.dev>
In-Reply-To: <466064.patch.038d3c30f6d6@nixpkgs.nixlore.dev>
References: <466064@nixpkgs.nixlore.dev> <466064.patch.038d3c30f6d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466064#discussion_r2572574419
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-pdf-sign/package.nix b/pkgs/by-name/op/open-pdf-sign/package.nix
> @@ -1,31 +1,53 @@
> [...]
>  
> -  buildCommand = ''
> -    install -Dm644 $src $out/lib/open-pdf-sign.jar
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/open-pdf-sign
> +    mv target/openpdfsign-${version}-jar-with-dependencies.jar $out/share/open-pdf-sign/open-pdf-sign.jar

This doesn't need to be done, the quotes would only be needed if the version had spaces, and we can guarantee that it doesn't.
