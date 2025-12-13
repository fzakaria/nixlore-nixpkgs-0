From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hoomd-blue: 2.3.4 -> 6.0.0, unbreak
Date: Sat, 13 Dec 2025 22:25:55 +0000
Message-ID: <448353.rc2616565854@nixpkgs.nixlore.dev>
In-Reply-To: <448353.rc2616548442@nixpkgs.nixlore.dev>
References: <448353@nixpkgs.nixlore.dev> <448353.rc2616548442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448353#discussion_r2616565854
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
> @@ -1,69 +1,70 @@
> [...]
> -  checkTarget = "test";
> +  # Tests are performed as part of the installPhase when -DBUILD_TESTING=TRUE,
> +  # not the checkPhase or installCheckPhase.
> +  # But leave doCheck here so people can override it as they may expect.
> +  doCheck = true;
>  
>    meta = {
>      homepage = "http://glotzerlab.engin.umich.edu/hoomd-blue/";

Switched to `https://glotzerlab.engin.umich.edu/software/` instead (which is what that link redirects to).
