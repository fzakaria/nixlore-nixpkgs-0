From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 04:14:30 +0000
Message-ID: <440963.c3268806279@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3268806279
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@glasgow-haskell-omelette The reason I used the rocksdb fork is because the rocksdb crate referenced by continuwuity in rc7 requires rocksdb 10.4. It doesn't build with any other version. Since I'd have to change the source anyway, using the fork is as much work as just using any other version.

And you have the option to not use jemalloc in the module! You can override the package in the module to be `services.matrix-continuwuity.package = pkgs.matrix-continuwuity.override { enableJemalloc = false; }` and it should beuild without jemalloc.
