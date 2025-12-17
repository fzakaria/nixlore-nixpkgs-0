From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fix missing python3Packages with those that live on pypi
Date: Wed, 17 Dec 2025 13:43:37 +0000
Message-ID: <471179.rc2627128099@nixpkgs.nixlore.dev>
In-Reply-To: <471179.rc2621644610@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev> <471179.rc2621644610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179#discussion_r2627128099
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polling/default.nix b/pkgs/development/python-modules/polling/default.nix
> @@ -1,40 +1,38 @@
> [...]
>  
> -  pythonImportsCheck = [ "polling" ];
> -
> -  nativeCheckInputs = [
> +  propagatedBuildInputs = [
>      mock
> -    pytestCheckHook
> +    pytest

[It looks like I should just disable pytestCheckPhase](https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2623172128). That being said, since the source is missing, it might make sense to drop the package. But, I think there's one dependency by linode-api.
