From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Fri, 22 Aug 2025 00:32:22 +0000
Message-ID: <435345.rc2292418753@nixpkgs.nixlore.dev>
In-Reply-To: <435345.patch.55e3abc8692b@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev> <435345.patch.55e3abc8692b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#discussion_r2292418753
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,192 @@
> [...]
> +  strictDeps = true;
> +  buildInputs =
> +    [ ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
> +    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
> +
> +  depsTargetTargetPropagated = lib.optionals stdenv.targetPlatform.isDarwin [
> +    apple-sdk_12

This is only needed on 1.25.
