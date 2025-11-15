From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] protonvpn-gui: 4.9.7 -> 4.12.0
Date: Sat, 15 Nov 2025 03:05:12 +0000
Message-ID: <456599.rc2529491983@nixpkgs.nixlore.dev>
In-Reply-To: <456599.patch.7d15ecc6059b@nixpkgs.nixlore.dev>
References: <456599@nixpkgs.nixlore.dev> <456599.patch.7d15ecc6059b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456599#discussion_r2529491983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
> @@ -45,14 +47,10 @@ buildPythonPackage rec {
> [...]
> -
> -    # manually install the python binding
> -    mkdir -p $out/${python.sitePackages}/proton/vpn/
> -    cp ./target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/libpython_proton_vpn_local_agent.so $out/${python.sitePackages}/proton/vpn/local_agent.so
> -
> -    runHook postInstall
> +  postBuild = ''
> +    ${python.interpreter} scripts/build_wheel.py

```suggestion
    ${python.pythonOnBuildForHost.interpreter} scripts/build_wheel.py
```
would be required for cross compilation but who knows if that would work anyway
