From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.video: Fix build & install
Date: Thu, 13 Nov 2025 16:15:04 +0000
Message-ID: <458729.rc2524084626@nixpkgs.nixlore.dev>
In-Reply-To: <458729.rc2523431439@nixpkgs.nixlore.dev>
References: <458729@nixpkgs.nixlore.dev> <458729.rc2523431439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458729#discussion_r2524084626
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/video/default.nix b/pkgs/development/octave-modules/video/default.nix
> @@ -18,8 +20,20 @@ buildOctavePackage rec {
>      hash = "sha256-fn9LNfuS9dSStBfzBjRRkvP50JJ5K+Em02J9+cHqt6w=";
>    };
>  
> +  preBuild = ''
> +    pushd src

This does actually work, because when `unpackPhase` finishes, we are left at the root of the octave-video repository, which itself has a `octave-video/src` directory. I think this only happens because we are fetching a Git repository, not a tarball. I agree though, `sourceRoot` should probably be set by `buildOctavePackage`. On the flip side, there is little reason for `sourceRoot` to be set, since people should not really be prodding the downloaded package code. Octave has its own build system that cooperates with `make` and `pkg-config` (among others), which means that the tarball is "everything". `buildOctavePackage` is meant to take that tarball that Octave can build and directs Octave to build it. The only "special" work Nix does here is run a `tar` command to *ensure* the tarball is in the format Octave expects.

`configurePhase` is disabled at the `buildOctavePackage` level. (https://github.com/NixOS/nixpkgs/blob/9c6fd546f2cbf010eaaf81950617f6a65f1cbff6/pkgs/development/interpreters/octave/build-octave-package.nix#L99) Most Octave packages don't actually use any configure script, and instead rely on Octave (which includes a small build system inside itself) to handle that for them. This `preBuild` stuff is just to create a tarball that Octave's internal build system knows how to unpack so Octave can do configure, compile, and install.

There is definitely room for improvement in `buildOctavePackage`, which could add flexibility to each of these package definitions. I do not have the bandwidth for something like that right now though.
