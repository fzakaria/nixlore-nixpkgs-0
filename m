From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: fix cmake 4 build failure
Date: Thu, 09 Oct 2025 12:41:12 +0000
Message-ID: <450022.rc2416663723@nixpkgs.nixlore.dev>
In-Reply-To: <450022.rc2415661771@nixpkgs.nixlore.dev>
References: <450022@nixpkgs.nixlore.dev> <450022.rc2415661771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450022#discussion_r2416663723
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -41,6 +42,12 @@ mkDerivation rec {
>    patches = [
>      # add support for SC_DATA_DIR and SC_PLUGIN_DIR env vars to override compile-time values
>      ./supercollider-3.12.0-env-dirs.patch
> +
> +    # Fixes the build with CMake 4
> +    (fetchpatch {
> +      url = "https://github.com/supercollider/supercollider/commit/7d1f3fbe54e122889489a2f60bbc6cd6bb3bce28.patch";

yeah, odd but makes sense. This package is actually out of date anyway, but the patch was quicker than dealing with whatever the upgrade is. There's an open PR blocked for a while now to do that upgrade, but in the end this package has no maintainer.
