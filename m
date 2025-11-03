From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] protonvpn-gui: 4.9.7 -> 4.12.0
Date: Mon, 03 Nov 2025 20:29:52 +0000
Message-ID: <456599.rc2487771906@nixpkgs.nixlore.dev>
In-Reply-To: <456599.patch.7d15ecc6059b@nixpkgs.nixlore.dev>
References: <456599@nixpkgs.nixlore.dev> <456599.patch.7d15ecc6059b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456599#discussion_r2487771906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
> @@ -45,14 +47,13 @@ buildPythonPackage rec {
> [...]
> -
> -    runHook postInstall
> +  buildPhase = ''
> +    runHook preBuild
> +    cargoBuildHook
> +    ${python.interpreter} scripts/build_wheel.py
> +    mkdir -p ./dist
> +    cp ./target/*.whl ./dist

Why not run these in `postBuild`?
