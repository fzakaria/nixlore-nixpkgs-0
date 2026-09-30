From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trailbase: 0.32.2 -> 0.35.7; fix version & build lib from src
Date: Wed, 30 Sep 2026 15:52:50 +0000
Message-ID: <568299.rc4146585787@nixpkgs.nixlore.dev>
In-Reply-To: <568299.rc4145241358@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev> <568299.rc4145241358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299#discussion_r4146585787
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trailbase/default.nix b/pkgs/development/python-modules/trailbase/default.nix
> @@ -69,17 +56,24 @@ buildPythonPackage (finalAttrs: {
>  
>    pythonImportsCheck = [ "trailbase" ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  # nixpkgs-update: no auto update
> +  #  (automatically sycned with trailbase package)

If `0.7.5` is ever [released](https://pypi.org/project/trailbase/#history) and `python3.pkgs.trailbase` quitely succeds then we will likely forget about changing the version to `0.7.5`.

I think I would prefer to see this addressed in this PR itself. Because we are making the decision to tie it's source to `pkgs.trailbase` and skip updating the python client separately. Now is the time I believe, to fix this thing which could potentially be forgotten.
