From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.locust: fix locust and locust.webui builds
Date: Tue, 23 Sep 2025 20:07:12 +0000
Message-ID: <441374.rc2373335255@nixpkgs.nixlore.dev>
In-Reply-To: <441374.rc2373223231@nixpkgs.nixlore.dev>
References: <441374@nixpkgs.nixlore.dev> <441374.rc2373223231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441374#discussion_r2373335255
X-GitHub-Login: magicquark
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

Actioned.
