From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.buildRPackage: remove unneeded deps
Date: Sat, 15 Aug 2026 04:14:29 +0000
Message-ID: <552702.rc3788462265@nixpkgs.nixlore.dev>
In-Reply-To: <552702.patch.196647045609@nixpkgs.nixlore.dev>
References: <552702@nixpkgs.nixlore.dev> <552702.patch.196647045609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552702#discussion_r3788462265
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -108,7 +90,6 @@ stdenv.mkDerivation (
>      # if not listed, the passed value will override the default value
>      "name"
>      "nativeBuildInputs"
> -    "buildInputs"

This change means `buildInputs` can be undefined, which breaks the build for any package with overrides that don't handle this case. Checking default.nix there's:

- Rhdf5lib
- arrow
- geojsonio
- hdf5r

Additionally `overrideBuildInputs` on line 174 also does not check if it's set.
