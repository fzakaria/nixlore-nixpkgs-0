From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 20:48:53 +0000
Message-ID: <600199.rc4879006669@nixpkgs.nixlore.dev>
In-Reply-To: <600199.rc4874965175@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.rc4874965175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4879006669
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210204853.eN6gF8SWAju7Z4aqmlO3LgQtGUuCYwUPno7FFKioIGg@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    OMP_NUM_THREADS = 1;
> +    NUMEXPR_MAX_THREADS = 1;
> +  };
> +
> +  buildInputs = [
> +    openmpi
> +    fftw'
> +  ];

There is no such thing as `non-python-buildtime` `buildPythonPackage` and `buildPythonModule` are wrapper functions around `mkDerivation`, and the latter does not recognize `dependencies` or `build-system` fields. When the underlying `mkDerivation` is invoked, exactly this happens:
```nix
stdenv.mkDerivation {
inherit
pname
meta
passthru 
pname
buildPhase
installPhase
;

buildinputs = buildinputs ++ dependencies;

nativeBuildInputs = build-system ++ nativeBuildInputs;
}
```
Why, then, do we still use the `dependencies` and `build-system` fields? Because that is the terminology used by the two functions `buildPythonPackage` and `buildPythonModule`, and because it allows for the execution of additional checks—such as type verification—before the data is passed on to the `mkDerivation` function. It serves as a safety layer, enabling us to interject custom program logic if necessary. By using `buildInputs` and `nativeBuildInputs` instead, you are actively undermining these capabilities. That is why you should avoid doing so.
