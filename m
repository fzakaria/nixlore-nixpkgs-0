From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Mon, 11 Aug 2025 11:57:23 +0000
Message-ID: <428076.rc2266484729@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2265011529@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2265011529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2266484729
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -110,8 +104,7 @@ rec {
>    parse = pkgs.lib.recurseIntoAttrs {
>      latest = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.latest; };
>      lix = pkgs.callPackage ./parse.nix { nix = pkgs.lix; };
> -    # TODO: Raise nixVersions.minimum to 2.24 and flip back to it.
> -    minimum = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_24; };
> +    nix_2_24 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_24; };

Sure. I wouldn't expect you to add TODOs that you don't agree with.

I do feel like we should be testing eval against the minver, but we can discuss if/how/when/where to do that _after_ this PR, as you say.
