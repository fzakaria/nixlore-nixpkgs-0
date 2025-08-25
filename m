From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvdisaster: 0.79.10 -> 0.79.10-pl5, modernization, added myself as maintainer
Date: Mon, 25 Aug 2025 09:47:31 +0000
Message-ID: <435662.rc2297645942@nixpkgs.nixlore.dev>
In-Reply-To: <435662.rc2297611655@nixpkgs.nixlore.dev>
References: <435662@nixpkgs.nixlore.dev> <435662.rc2297611655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435662#discussion_r2297645942
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
> @@ -61,25 +66,16 @@ stdenv.mkDerivation rec {
> [...]
> -        echo "Running $test"
> -        ./"$test"
> -      esac
> -    done
> +      --replace-fail /dev/shm "$TMP/log" \
> +      --replace-fail /var/tmp "$TMP"
> +
> +    ./runtests.sh

The Makefile is a stub, unfortunately: https://github.com/speed47/dvdisaster/blob/master/Makefile, hence me going for this approach
