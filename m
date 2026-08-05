From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kener,nixos/kener: init at 4.1.2, init module
Date: Wed, 05 Aug 2026 12:53:35 +0000
Message-ID: <549506.rc3720699322@nixpkgs.nixlore.dev>
In-Reply-To: <549506.patch.dd959a04269a@nixpkgs.nixlore.dev>
References: <549506@nixpkgs.nixlore.dev> <549506.patch.dd959a04269a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549506#discussion_r3720699322
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kener/package.nix b/pkgs/by-name/ke/kener/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      --add-flags $out/lib/node_modules/kener/build/main.js \
> +      --chdir $out/lib/node_modules/kener
> +  '';
> +  postInstall = ''
> +    cp -r build $out/lib/node_modules/kener/
> +    mv $out/lib/node_modules/kener $out/lib
> +    ln -s $out/lib/kener $out/lib/node_modules/kener
> +  '';

maybe provide a comment that this is required because of the type stripping thing
