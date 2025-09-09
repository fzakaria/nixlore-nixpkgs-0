From: "glasgow-haskell-omelette" <glasgow-haskell-omelette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 04:32:19 +0000
Message-ID: <440963.c3268832921@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3268832921
X-GitHub-Login: glasgow-haskell-omelette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @glasgow-haskell-omelette The reason I used the rocksdb fork is because the rocksdb crate referenced by continuwuity in rc7 requires rocksdb 10.4. It doesn't build with any other version. Since I'd have to change the source anyway, using the fork is as much work as just using any other version.

does it not work with nixpkgs' 10.5? we build and run continuwuity with rocksdb 10.5.1 (as indicated by both our used nixpkgs commit and the dependencies according to `nix-tree`). here is an excerpt from our build derivation (beware, crate2nix):
```nix
rust-librocksdb-sys = a: {
  nativeBuildInputs = with pkgs; [pkg-config rustPlatform.bindgenHook];
  buildInputs = [pkgs.rocksdb] ++ (with pkgs; [liburing]);
  ROCKSDB_INCLUDE_DIR = "${pkgs.rocksdb}/include";
  ROCKSDB_LIB_DIR = "${pkgs.rocksdb}/lib";
};
```

> And you have the option to not use jemalloc in the module! You can override the package in the module to be `matrix.continuwuity.override { enableJemalloc = true; }` and it should beuild without jemalloc.

this one re-read your new version and is slightly confused by this. you seem to be enabling the jemalloc features in both rocksdb and continuwuity when that is set, but you are also preloading jemalloc

in this one's experience, building with jemalloc *and* preloading jemalloc also causes a segfault, although not immediately, but rather once the db is actually used. additionally, it doesn't seem useful? since you are building with jemalloc and immediately replacing it with the preloaded one.

going to leave the rest of its comments as a proper review
