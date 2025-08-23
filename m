From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cynthion: make udev rules accessible
Date: Sat, 23 Aug 2025 07:08:38 +0000
Message-ID: <436000.rc2295378694@nixpkgs.nixlore.dev>
In-Reply-To: <436000.patch.1df0ced67d39@nixpkgs.nixlore.dev>
References: <436000@nixpkgs.nixlore.dev> <436000.patch.1df0ced67d39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436000#discussion_r2295378694
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
> @@ -72,6 +72,12 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "cynthion" ];
>  
> +  # Make udev rules available for NixOS option services.udev.packages
> +  postInstall = ''
> +    mkdir -p $out/lib/udev/rules.d
> +    cp $out/lib/python3.13/site-packages/cynthion/assets/54-cynthion.rules $out/lib/udev/rules.d/

You should add an argument for `python` at the top of this expression, and:

```suggestion
    install -Dm444 $out/${python.sitePackages}/cynthion/assets/54-cynthion.rules $out/lib/udev/rules.d/54-cynthion.rules
```
