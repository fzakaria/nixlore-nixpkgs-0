From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 17:07:06 +0000
Message-ID: <553326.rc3792298236@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3792298236
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -58,9 +58,5 @@ lib.extendMkDerivation {
>            plugins = callPackage ../plugins/tests.nix { ide = finalAttrs.finalPackage; };
>          };
>        };
> -
> -      meta = meta // {
> -        teams = [ lib.teams.jetbrains ];
> -      };

Agreed. This is an obvious separation of concerns win; the builder is responsible for building packages, but the packages themselves should be responsible for declaring who maintains them. It is entirely possible that someone else will maintain a package built with this builder, or that this builder will be used outside of Nixpkgs. E.g., maybe at some point, we'll migrate Android Studio to using this builder too...
