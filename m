From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlTestHook: use meta.badPlatforms to allow usage of lib.meta.availableOn; libpqxx: use lib.meta.availableOn to only run tests when supported
Date: Thu, 26 Feb 2026 09:36:45 +0000
Message-ID: <493674.rc2857980468@nixpkgs.nixlore.dev>
In-Reply-To: <493674.patch.60f99b444878@nixpkgs.nixlore.dev>
References: <493674@nixpkgs.nixlore.dev> <493674.patch.60f99b444878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493674#discussion_r2857980468
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgresqlTestHook/package.nix b/pkgs/by-name/po/postgresqlTestHook/package.nix
> @@ -10,5 +10,5 @@ makeSetupHook {
>      simple = callPackage ./test.nix { };
>    };
>    # See comment in postgresql's generic.nix doInstallCheck section.
> -  meta.broken = stdenv.hostPlatform.isDarwin;
> +  meta.badPlatforms = lib.platforms.darwin;

I think this is a good change, but all references to `postgresqlTestHook.meta.broken` need to be switched to `lib.meta.availableOn` at the same time.
