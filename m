From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzham: 1.0 -> 1.0-unstable-2023-05-14
Date: Tue, 04 Nov 2025 18:04:18 +0000
Message-ID: <455885.rc2491594544@nixpkgs.nixlore.dev>
In-Reply-To: <455885.patch.3cce15be8076@nixpkgs.nixlore.dev>
References: <455885@nixpkgs.nixlore.dev> <455885.patch.3cce15be8076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455885#discussion_r2491594544
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lzham/package.nix b/pkgs/by-name/lz/lzham/package.nix
> @@ -5,22 +5,33 @@
> [...]
> +    cmake --install . --prefix=$out
> +
>      mkdir -p $out/bin
> -    cp ../bin_linux/lzhamtest $out/bin
> +    cp lzhamtest/lzhamtest $out/bin/
> +  '';
> +
> +  postPatch = ''

nit: patch happens before build and therefore is typically *before* install phse overrides in package recipes. Not  functional issue though, which is why this is a nit. Feel free to ignore this one.
