From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] symengine: modernize; fix downstream build with cmake v4
Date: Fri, 03 Oct 2025 23:51:30 +0000
Message-ID: <447644.rc2403589269@nixpkgs.nixlore.dev>
In-Reply-To: <447644.patch.1d4e4b48d918@nixpkgs.nixlore.dev>
References: <447644@nixpkgs.nixlore.dev> <447644.patch.1d4e4b48d918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447644#discussion_r2403589269
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
> @@ -47,15 +49,17 @@ buildPythonPackage rec {
>  
>    checkPhase = ''
>      runHook preCheck
> +
>      mkdir empty && cd empty
> -    ${python.interpreter} ../bin/test_python.py
> +    python ../bin/test_python.py

No, python interpreter may not be named python, e.g. pypy.
