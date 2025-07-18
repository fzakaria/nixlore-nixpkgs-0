From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_91: mark as broken on darwin
Date: Fri, 18 Jul 2025 17:08:13 +0000
Message-ID: <426430.rc2216537145@nixpkgs.nixlore.dev>
In-Reply-To: <426430.rc2216432524@nixpkgs.nixlore.dev>
References: <426430@nixpkgs.nixlore.dev> <426430.rc2216432524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426430#discussion_r2216537145
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/3.nix b/pkgs/servers/http/couchdb/3.nix
> @@ -68,6 +68,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://couchdb.apache.org";
>      license = licenses.asl20;
>      platforms = platforms.all;
> +    broken = stdenv.hostPlatform.isDarwin; # spidermonkey is broken on darwin

I don't consider it a nit, but key for maintainability of such a big package set like nixpkgs. Knowledge about packge X shouldn't be spread around the tree. Nobody will be able to keep up on a bigger scale.
