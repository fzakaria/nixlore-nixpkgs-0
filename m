From: "chpohl" <chpohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Tue, 02 Jun 2026 09:02:52 +0000
Message-ID: <526088.rc3339969499@nixpkgs.nixlore.dev>
In-Reply-To: <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev> <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#discussion_r3339969499
X-GitHub-Login: chpohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisearch/package.nix b/pkgs/by-name/re/redisearch/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    gbenchmark
> +    gtest
> +    libxcrypt
> +    openssl
> +    robin-map
> +    spdlog
> +    tomlplusplus'
> +  ];

The `find_package(GTest REQUIRED)` and `find_package(benchmark REQUIRED)` in the vecsim-external-libs.patch are inside an `if(VECSIM_BUILD_TESTS)` guard. If tests aren't being run during the build (which they shouldn't be — there's no doCheck), these packages are unnecessary closure bloat.
