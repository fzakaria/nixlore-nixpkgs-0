From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyside6: Add numpy support
Date: Tue, 10 Feb 2026 05:38:33 +0000
Message-ID: <488767.rc2785904619@nixpkgs.nixlore.dev>
In-Reply-To: <488767@nixpkgs.nixlore.dev>
References: <488767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488767#discussion_r2785904619
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -118,9 +121,15 @@ stdenv.mkDerivation (finalAttrs: {
>        ]
>    );
>  
> -  propagatedBuildInputs = [ shiboken6 ];
> +  propagatedBuildInputs = [
> +    shiboken6
> +    python.pkgs.numpy

Shouldn't need it as both buildInputs and propagatedBuildInputs, and also you should take `numpy` from the function arguments, not `python.pkgs`.
