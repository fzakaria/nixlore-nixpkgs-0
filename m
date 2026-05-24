From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.obspec: skip pytest-mypy-plugins test under sandbox
Date: Sun, 24 May 2026 12:06:25 +0000
Message-ID: <523365.rc3294407180@nixpkgs.nixlore.dev>
In-Reply-To: <523365.rc3294321547@nixpkgs.nixlore.dev>
References: <523365@nixpkgs.nixlore.dev> <523365.rc3294321547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523365#discussion_r3294407180
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/obspec/default.nix b/pkgs/development/python-modules/obspec/default.nix
> @@ -33,16 +27,11 @@ buildPythonPackage (finalAttrs: {
> [...]
> -  pythonImportsCheck = [ "obspec" ];
> -
> -  nativeCheckInputs = [
> -    pytestCheckHook
> -    mypy
> -  ];
> +  # only test is a pytest-mypy-plugins case whose mypy subprocess
> +  # cannot find the installed obspec module under the build sandbox

I think it's `MYPYPATH`. I got it working just now.
