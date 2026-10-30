From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trailbase: 0.32.2 -> 0.35.7; fix version & build lib from src
Date: Fri, 30 Oct 2026 07:27:23 +0000
Message-ID: <568299.rc4421369910@nixpkgs.nixlore.dev>
In-Reply-To: <568299.rc4145241358@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev> <568299.rc4145241358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299#discussion_r4421369910
X-GitHub-Login: eljamm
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

> If `0.7.5` is ever [released](https://pypi.org/project/trailbase/#history) and `python3.pkgs.trailbase` quitely succeds then we will likely forget about changing the version to `0.7.5`.

I don't think this will quietly succeed because Python packages have a version check. If there is a mismatch, it will fail.
