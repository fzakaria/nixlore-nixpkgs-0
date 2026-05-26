From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.item-synchronizer: relax bubop bound
Date: Tue, 26 May 2026 19:13:47 +0000
Message-ID: <523520.rc3306259959@nixpkgs.nixlore.dev>
In-Reply-To: <523520.patch.2aabfbbca90c@nixpkgs.nixlore.dev>
References: <523520@nixpkgs.nixlore.dev> <523520.patch.2aabfbbca90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523520#discussion_r3306259959
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/item-synchronizer/default.nix b/pkgs/development/python-modules/item-synchronizer/default.nix
> @@ -20,7 +20,9 @@ buildPythonPackage rec {
>    };
> 
>    postPatch = ''
> -    substituteInPlace pyproject.toml --replace-fail 'bidict = "^0.21.4"' 'bidict = "^0.23"'
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'bidict = "^0.21.4"' 'bidict = "^0.23"' \
> +      --replace-fail '{ version = ">=0.1.8 <0.2", allow-prereleases = true }' '">=0.1.8"'
>    '';

Try pythonRelaxDeps?
