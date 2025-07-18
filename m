From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_91: mark as broken on darwin
Date: Fri, 18 Jul 2025 16:25:18 +0000
Message-ID: <426430.rc2216441943@nixpkgs.nixlore.dev>
In-Reply-To: <426430.rc2216432524@nixpkgs.nixlore.dev>
References: <426430@nixpkgs.nixlore.dev> <426430.rc2216432524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426430#discussion_r2216441943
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

I'd prefer to leave it explicitly in here. I'm not convinced couchdb3 is well maintained, and having a dependency on spidermonkey is a concern for me on Darwin given that spidermonkey_91 has been failing for 7 months and nobody has bothered. 

If and when someone cares enough to resurrect the support for couchdb3 on darwin then they can remove this.
