From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pytango,zapf,quango,pluto}: init
Date: Mon, 03 Aug 2026 11:26:23 +0000
Message-ID: <547650.rc3703466272@nixpkgs.nixlore.dev>
In-Reply-To: <547650.patch.80a258587cad@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev> <547650.patch.80a258587cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650#discussion_r3703466272
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytango/default.nix b/pkgs/development/python-modules/pytango/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  build-system = [
> +    scikit-build-core
> +    pybind11
> +    numpy
> +    pybind11-stubgen

The build seems to skip stub generation because `cmake/gen_stubs.sh` has an unpatched `/usr/bin/env bash` shebang. You probably need to add `patchShebangs cmake/gen_stubs.sh` in postPatch to fix this, although I did not test it.
