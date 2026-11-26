From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Thu, 26 Nov 2026 14:58:20 +0000
Message-ID: <474177.rc4710094911@nixpkgs.nixlore.dev>
In-Reply-To: <474177.patch.d8160dd37f70@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev> <474177.patch.d8160dd37f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#discussion_r4710094911
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trafficserver10/package.nix b/pkgs/by-name/tr/trafficserver10/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  ++ lib.optional withHwloc hwloc
> +  ++ lib.optional withImageMagick imagemagick
> +  ++ lib.optional withJansson jansson
> +  ++ lib.optional withKyotoCabinet kyotocabinet
> +  ++ lib.optional withCurses ncurses
> +  ++ lib.optional withLuaJIT luajit
> +  ++ lib.optional withUnwind libunwind
> +  ++ lib.optional withMaxmindDB libmaxminddb;

I would prefer to continue using `lib.optionals` here.


```suggestion
  ++ lib.optionals withBrotli [ brotli ]
  ++ lib.optionals withCap [ libcap ]
  ++ lib.optionals withCjose [ cjose ]
  ++ lib.optionals withCurl [ curl ]
  ++ lib.optionals withHiredis [ hiredis ]
  ++ lib.optionals withHwloc [ hwloc ]
  ++ lib.optionals withImageMagick [ imagemagick ]
  ++ lib.optionals withJansson [ jansson ]
  ++ lib.optionals withKyotoCabinet [ kyotocabinet ]
  ++ lib.optionals withCurses [ ncurses ]
  ++ lib.optionals withLuaJIT [ luajit ]
  ++ lib.optionals withUnwind [ libunwind ]
  ++ lib.optionals withMaxmindDB [ libmaxminddb ];
```
