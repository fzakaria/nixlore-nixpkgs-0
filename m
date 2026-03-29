From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Sun, 29 Mar 2026 04:06:10 +0000
Message-ID: <504426.rc3005680040@nixpkgs.nixlore.dev>
In-Reply-To: <504426.rc3005378589@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev> <504426.rc3005378589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#discussion_r3005680040
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -63,6 +63,10 @@ buildPythonPackage (finalAttrs: {
>        --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
>    '';
>  
> +  mesonFlags = [

In case you set the baseline exactly depending on the actual system, you should also set `cpu-dispatch=none` to prevent it from generating any other code paths. See the docs here: https://numpy.org/doc/stable/reference/simd/build-options.html#building-for-local-use-only
