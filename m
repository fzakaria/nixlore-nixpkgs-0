From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca: fix cross-compiled builds
Date: Sat, 01 Nov 2025 22:10:04 +0000
Message-ID: <453917.rc2483972949@nixpkgs.nixlore.dev>
In-Reply-To: <453917.rc2483910181@nixpkgs.nixlore.dev>
References: <453917@nixpkgs.nixlore.dev> <453917.rc2483910181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453917#discussion_r2483972949
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
> @@ -47,7 +49,12 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    ];
>  
> +  depsBuildBuild = [ pkg-config ];
> +
>    nativeBuildInputs = [
> +    buildPackages.gtk3
> +    buildPackages.python3
> +    buildPackages.python3Packages.pygobject3

added. and rebased.
