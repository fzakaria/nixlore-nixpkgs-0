From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: add update script
Date: Mon, 29 Dec 2025 10:16:24 +0000
Message-ID: <474857.rc2650639700@nixpkgs.nixlore.dev>
In-Reply-To: <474857.rc2650187349@nixpkgs.nixlore.dev>
References: <474857@nixpkgs.nixlore.dev> <474857.rc2650187349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474857#discussion_r2650639700
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
> @@ -9,7 +9,7 @@
>  
>  let
>    pname = "notesnook";
> -  version = "3.3.5";
> +  version = lib.removeSuffix "\n" (builtins.readFile ./version.txt);

ugh, that's frustrating. changed it to just `sed` the package.nix, I will cross my fingers that nothing weird ever happens as a result of putting a version number in a regex...
