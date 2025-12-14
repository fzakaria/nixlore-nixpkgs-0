From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: 0.7.2 -> 0.8.1
Date: Sun, 14 Dec 2025 19:47:12 +0000
Message-ID: <470531.rc2617435080@nixpkgs.nixlore.dev>
In-Reply-To: <470531.patch.f524703b5b71@nixpkgs.nixlore.dev>
References: <470531@nixpkgs.nixlore.dev> <470531.patch.f524703b5b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470531#discussion_r2617435080
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -48,6 +50,7 @@ stdenv.mkDerivation rec {
>      iniparser
>      libmemcached
>      mapnik
> +    ps

As `ps` is only required during build-time, I think it should be [moved to `nativeBuildInputs`](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#a-propagated-dependency). What do you think?
