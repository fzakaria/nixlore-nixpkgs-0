From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Tue, 13 Jan 2026 21:19:13 +0000
Message-ID: <477313.rc2688157226@nixpkgs.nixlore.dev>
In-Reply-To: <477313.patch.b24794f9dc3d@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev> <477313.patch.b24794f9dc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#discussion_r2688157226
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -117,6 +130,25 @@ buildPythonPackage rec {
>      runHook postCheck
>    '';
>  
> +  passthru.tests.sage =
> +    let
> +      sage' = sage.override {

There should probably be a package for this, since some SnapPy features can only be used in sage, and there is currently no easy way to do so. Maybe it could be a nix-based alternative to [this](https://hub.docker.com/r/computop/sage/) docker image.
