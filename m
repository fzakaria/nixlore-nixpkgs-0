From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3arena: flag broken with a friendly message when pak0.pk3 is unavailable
Date: Tue, 16 Jun 2026 22:09:08 +0000
Message-ID: <532468.rc3424328026@nixpkgs.nixlore.dev>
In-Reply-To: <532468.patch.d0d0d13b648c@nixpkgs.nixlore.dev>
References: <532468@nixpkgs.nixlore.dev> <532468.patch.d0d0d13b648c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532468#discussion_r3424328026
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/content/arena.nix b/pkgs/games/quake3/content/arena.nix
> @@ -1,39 +1,20 @@
> [...]
> -in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "quake3arenadata";
> -  inherit version;
> +  version = "1.32c";
>  
> -  src = requireFile rec {
> +  src = requireFile {

First time I've come across `requireFile`. I wonder if this is a common pattern in Nixpkgs?
