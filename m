From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonMetadataCheckHook: init
Date: Thu, 25 Jun 2026 17:15:07 +0000
Message-ID: <532778.rc3476273464@nixpkgs.nixlore.dev>
In-Reply-To: <532778.patch.9f1baceb9164@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev> <532778.patch.9f1baceb9164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778#discussion_r3476273464
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpiod/default.nix b/pkgs/development/python-modules/gpiod/default.nix
> @@ -21,6 +21,9 @@ buildPythonPackage {
>    doCheck = false;
>    pythonImportsCheck = [ "gpiod" ];
>  
> +  # the tag component of the version doesn't align
> +  env.dontCheckPythonMetadata = true;

This is only ever used as a bash variable, no need to have it as an actual env-var.
Same for other packages.
