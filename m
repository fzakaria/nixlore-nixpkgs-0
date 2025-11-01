From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca: fix cross-compiled builds
Date: Sat, 01 Nov 2025 20:47:26 +0000
Message-ID: <453917.rc2483910181@nixpkgs.nixlore.dev>
In-Reply-To: <453917.patch.a16a4f1fe036@nixpkgs.nixlore.dev>
References: <453917@nixpkgs.nixlore.dev> <453917.patch.a16a4f1fe036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453917#discussion_r2483910181
X-GitHub-Login: SuperSandro2000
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

We should add a short comment to make sure we understand why this was required in a few months.
