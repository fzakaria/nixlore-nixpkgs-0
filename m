From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qiling: 1.4.6 -> 1.4.7
Date: Mon, 06 Apr 2026 21:21:02 +0000
Message-ID: <506904.rc3041763901@nixpkgs.nixlore.dev>
In-Reply-To: <506904.rc3039559551@nixpkgs.nixlore.dev>
References: <506904@nixpkgs.nixlore.dev> <506904.rc3039559551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506904#discussion_r3041763901
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiling/default.nix b/pkgs/development/python-modules/qiling/default.nix
> @@ -41,18 +45,20 @@ buildPythonPackage rec {
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'capstone = "^4"' 'capstone = "^5"' \
> +      --replace-fail 'unicorn = "2.1.3"' 'unicorn = ">=2.1.3"'
> +  '';
>  
> -  pythonImportsCheck = [ "qiling" ];
> +  doCheck = true;

So, running `unittestCheckHook` does run unittests, but now they fail because qilings repo isn't the finest quality (it attempts to run tests which import libraries not required by pyproject.toml). As far as I can see `unittestCheckHook` doesn't really support excluding tests. Can I disable tests alltogether and have just import check for now?
