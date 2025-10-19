From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Sun, 19 Oct 2025 01:31:46 +0000
Message-ID: <452792.rc2442713572@nixpkgs.nixlore.dev>
In-Reply-To: <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev> <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#discussion_r2442713572
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
> @@ -1,109 +1,252 @@
> [...]
> +    "-DENABLE_GIT_VERSION=OFF"
> +    "-DWITH_ASAN=${if withAsan then "ON" else "OFF"}"
> +    "-DWITH_AWS=${if withAws then "ON" else "OFF"}"
> +    "-DWITH_GCP=${if withGcp then "ON" else "OFF"}"
> +    "-DWITH_GPERF=${if withGperf then "ON" else "OFF"}"
> +    "-DWITH_SEARCH=${if withSearch then "ON" else "OFF"}"
> +    "-DWITH_USAN=${if withUsan then "ON" else "OFF"}"
>    ];

One nit I didn't notice earlier, take it or leave it.

```suggestion
  cmakeFlags = [
    (lib.cmakeFeature "CMAKE_AR" "${gcc-unwrapped}/bin/gcc-ar")
    (lib.cmakeFeature "CMAKE_RANLIB" "${gcc-unwrapped}/bin/gcc-ranlib")
    (lib.cmakeBool "ENABLE_GIT_VERSION" false)
    (lib.cmakeBool "WITH_ASAN" withAsan)
    (lib.cmakeBool "WITH_AWS" withAws)
    (lib.cmakeBool "WITH_GCP" withGcp)
    (lib.cmakeBool "WITH_GPERF" withGperf)
    (lib.cmakeBool "WITH_SEARCH" withSearch)
    (lib.cmakeBool "WITH_USAN" withUsan)
  ];
```
