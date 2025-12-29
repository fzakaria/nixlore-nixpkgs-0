From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: add update script
Date: Mon, 29 Dec 2025 04:50:48 +0000
Message-ID: <474857.rc2650187349@nixpkgs.nixlore.dev>
In-Reply-To: <474857.patch.c4918c3cdb46@nixpkgs.nixlore.dev>
References: <474857@nixpkgs.nixlore.dev> <474857.patch.c4918c3cdb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474857#discussion_r2650187349
X-GitHub-Login: Aleksanaa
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

Don't put version in another file, r-ryantm won't consider it updates successfully if it doesn't find version number in main nix file
