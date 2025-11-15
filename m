From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-orc: 2.1.2 -> 2.2.1, arrow-cpp: 20.0.0 -> 22.0.0
Date: Sat, 15 Nov 2025 16:14:12 +0000
Message-ID: <461569.rc2529980199@nixpkgs.nixlore.dev>
In-Reply-To: <461569.rc2529943504@nixpkgs.nixlore.dev>
References: <461569@nixpkgs.nixlore.dev> <461569.rc2529943504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461569#discussion_r2529980199
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
> @@ -188,55 +190,60 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DARROW_MIMALLOC=ON"
> -    "-DARROW_SUBSTRAIT=ON"
> -    "-DARROW_FLIGHT=${if enableFlight then "ON" else "OFF"}"
> -    "-DARROW_FLIGHT_TESTING=${if enableFlight then "ON" else "OFF"}"
> -    "-DARROW_S3=${if enableS3 then "ON" else "OFF"}"
> -    "-DARROW_GCS=${if enableGcs then "ON" else "OFF"}"
> -    "-DARROW_ORC=ON"
> +    (lib.cmakeBool "CMAKE_FIND_PACKAGE_PREFER_CONFIG" true)

I don't want to just close this, as I can see that you are still working on it. If you intend to open dedicated PRs for orc and google-cloud-cpp (and whatever else comes up), then no harm done. In this case it would have prevented my irritation if you had mentioned this in the description.
