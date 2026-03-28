From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Sat, 28 Mar 2026 21:58:16 +0000
Message-ID: <504426.rc3005378589@nixpkgs.nixlore.dev>
In-Reply-To: <504426.patch.04acd24d8181@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev> <504426.patch.04acd24d8181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#discussion_r3005378589
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -63,6 +63,10 @@ buildPythonPackage (finalAttrs: {
>        --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
>    '';
>  
> +  mesonFlags = [

I would add a comment to this briefly explaining the motivation, since it's specific to NumPy and the [documentation](https://numpy.org/devdocs//reference/simd/build-options.html#cpu-build-options) on it is possibly not as clear as it could be. Possibly also mention that a future improvement would be to use `stdenv.hostPlatform` to detect a better baseline to use, for folks who are tuning all of their software for maximum performance.
