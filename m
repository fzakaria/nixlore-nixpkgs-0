From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Sun, 14 Sep 2025 02:31:22 +0000
Message-ID: <440963.rc2347082906@nixpkgs.nixlore.dev>
In-Reply-To: <440963.rc2346838331@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev> <440963.rc2346838331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#discussion_r2347082906
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -13,35 +13,94 @@
> [...]
> +              "-DWITH_TRACE_TOOLS=0"
> +              # we dont need to build rocksdb tests
> +              "-DWITH_TESTS=0"
> +              # we use rust-rocksdb via C interface and dont need C++ RTTI
> +              "-DUSE_RTTI=0"
> +              "-DPORTABLE=1"
> +            ];
> +          outputs = [ "out" ];

If I don't override outputs then we get:

```sh
error: builder for '/nix/store/x1y5ga76jr0nhzsgbj2gzilpmrqj37zn-rocksdb-10.4.2.drv' failed to produce output path for output 'tools' at '/nix/store/xmmax9vl5ly115la4smc6rn6pb0yihq2-rocksdb-10.4.2-tools'
```
