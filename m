From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_91: mark as broken on darwin
Date: Fri, 18 Jul 2025 17:05:52 +0000
Message-ID: <426430.rc2216527199@nixpkgs.nixlore.dev>
In-Reply-To: <426430.rc2216432524@nixpkgs.nixlore.dev>
References: <426430@nixpkgs.nixlore.dev> <426430.rc2216432524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426430#discussion_r2216527199
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/3.nix b/pkgs/servers/http/couchdb/3.nix
> @@ -68,6 +68,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://couchdb.apache.org";
>      license = licenses.asl20;
>      platforms = platforms.all;
> +    broken = stdenv.hostPlatform.isDarwin; # spidermonkey is broken on darwin

I've updated the PR, but consider this entire thread a nit pick. It doesn't hurt anybody to also block couchdb3, and we should be limiting building of packages unnecessarily that nobody uses, even if and when it would be fixed.
