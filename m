From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/build: build nixpkgs tarball
Date: Tue, 22 Jul 2025 20:46:45 +0000
Message-ID: <427434.rc2223792168@nixpkgs.nixlore.dev>
In-Reply-To: <427434.rc2223788122@nixpkgs.nixlore.dev>
References: <427434@nixpkgs.nixlore.dev> <427434.rc2223788122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427434#discussion_r2223792168
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -113,4 +113,12 @@ in
> [...]
>    };
>    shell = import ../shell.nix { inherit nixpkgs system; };
> +  tarball = import ../pkgs/top-level/make-tarball.nix {
> +    nixpkgs = nixpkgs';
> +    officialRelease = false;
> +    inherit pkgs lib-tests;
> +    # 2.28 / 2.29 take 9x longer than 2.30 or Lix.
> +    # TODO: Switch back to nixVersions.latest

This is probably one of the things that would be enough to run in a merge-queue and not on every push, eventually.

The problem with this specifically is, that it depends on *all* of nixpkgs, so basically *any* change will invalidate the hash and rebuild it. While all the other things we build are taken from cachix if they don't change - and for example the `shell` build we do, almost never changes (only when the pin is updated).

Thus, there is not much chance to optimize anymore :/.
