From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Sun, 22 Mar 2026 19:38:12 +0000
Message-ID: <477313.rc2971977887@nixpkgs.nixlore.dev>
In-Reply-To: <477313.rc2971861380@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev> <477313.rc2971861380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#discussion_r2971977887
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spherogram/default.nix b/pkgs/development/python-modules/spherogram/default.nix
> @@ -39,6 +44,12 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "spherogram" ];
>  
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python.interpreter} -m spherogram.test

Yep, I just tested it locally.
The exit code is the number of failed tests: https://github.com/3-manifolds/Spherogram/blob/2.4.1_as_released/spherogram_src/test.py#L72
