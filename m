From: "glasgow-haskell-omelette" <glasgow-haskell-omelette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 04:33:22 +0000
Message-ID: <440963.rc2331982425@nixpkgs.nixlore.dev>
In-Reply-To: <440963.patch.b6fb3450ea19@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev> <440963.patch.b6fb3450ea19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#discussion_r2331982425
X-GitHub-Login: glasgow-haskell-omelette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -17,48 +17,111 @@
> [...]
> -    jemalloc = rust-jemalloc-sys';
> -  };
> +  rocksdb' =
> +    (rocksdb.override {
> +      inherit enableLiburing;
> +      # rocksdb does not support prefixed jemalloc, which is required on darwin
> +      enableJemalloc = enableJemalloc && !stdenv.hostPlatform.isDarwin;
> +      jemalloc = rust-jemalloc-sys';

you are mixing two different jemallocs, `rust-jemalloc-sys` and `jemalloc`. this doesn't seem useful, causes unnecessary rebuilds, and, in this one's experience, causes instability
