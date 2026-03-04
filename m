From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Wed, 04 Mar 2026 01:26:12 +0000
Message-ID: <490383.rc2881318238@nixpkgs.nixlore.dev>
In-Reply-To: <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev> <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#discussion_r2881318238
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,49 +1,150 @@
> [...]
> +  # Reason: those scripts call `wget` at build time
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # sass-embedded ships a prebuilt ELF with a FHS interpreter path; patch it for Nix.
> +    for dart_bin in $(find node_modules -type f -path '*/dart-sass/src/dart'); do
> +      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} "$dart_bin"
> +    done

Can we replace it with `lib.getExe dart-sass`?

https://github.com/NixOS/nixpkgs/blob/07494573efd6ff4cd696321c1132319e868bcfa4/pkgs/by-name/re/redisinsight/package.nix#L115
