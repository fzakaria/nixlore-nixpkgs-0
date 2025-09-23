From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.locust: fix locust and locust.webui builds
Date: Tue, 23 Sep 2025 19:10:04 +0000
Message-ID: <441374.rc2373223231@nixpkgs.nixlore.dev>
In-Reply-To: <441374.patch.47ea10eaabd5@nixpkgs.nixlore.dev>
References: <441374@nixpkgs.nixlore.dev> <441374.patch.47ea10eaabd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441374#discussion_r2373223231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locust/default.nix b/pkgs/development/python-modules/locust/default.nix
> @@ -49,6 +50,11 @@ buildPythonPackage rec {
>      src = "${src}/locust/webui";
>    };
>  
> +  preBuild = ''
> +    mkdir -p $out/${python.sitePackages}/${pname}/webui/dist
> +    ln -sf ${webui}/dist/* $out/${python.sitePackages}/${pname}/webui/dist

```suggestion
    mkdir -p $out/${python.sitePackages}/locust/webui/dist
    ln -sf ${webui}/dist/* $out/${python.sitePackages}/locust/webui/dist
```
pname matches that just by coincidence and not logically.
