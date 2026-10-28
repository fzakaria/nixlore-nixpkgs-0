From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-08-20
Date: Wed, 28 Oct 2026 21:46:46 +0000
Message-ID: <554614.rc4406415383@nixpkgs.nixlore.dev>
In-Reply-To: <554614.rc3852555159@nixpkgs.nixlore.dev>
References: <554614@nixpkgs.nixlore.dev> <554614.rc3852555159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554614#discussion_r4406415383
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
> @@ -17,11 +17,11 @@ buildPythonPackage rec {
> [...]
>  
> -  build-system = [ setuptools ];
> +  build-system = [ setuptools_80 ];
>  
>    dependencies = [
>      distutils # for distutils.command in pbr/packaging.py
> -    setuptools # for pkg_resources
> +    setuptools_80 # for pkg_resources

Could you please explain your reasons why this wouldn't work? This change was made by me in PR #549608 and it did make jenkins-job-builder work. Now, since setuptools_80 isn't pinned anymore, jenkins-job-builder doesn't work again. I've just pinned it locally again and jenkins-job-builder works as expected.
