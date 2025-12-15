From: "hummeltech" <hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: 0.7.2 -> 0.8.1
Date: Mon, 15 Dec 2025 18:32:37 +0000
Message-ID: <470531.rc2620432746@nixpkgs.nixlore.dev>
In-Reply-To: <470531.rc2617435080@nixpkgs.nixlore.dev>
References: <470531@nixpkgs.nixlore.dev> <470531.rc2617435080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470531#discussion_r2620432746
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -48,6 +50,7 @@ stdenv.mkDerivation rec {
>      iniparser
>      libmemcached
>      mapnik
> +    ps

Yes, this is `required` for running the test suite:
https://github.com/openstreetmap/mod_tile/blob/master/tests/CMakeLists.txt#L33

There are also two `optional` binaries used during test runs (if present):
- `memcached`
- `jq`
