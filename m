From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopengl: fix runtimeLibs, enable checks on linux
Date: Thu, 29 Oct 2026 17:34:45 +0000
Message-ID: <580590.rc4415759919@nixpkgs.nixlore.dev>
In-Reply-To: <580590.patch.75680aeff052@nixpkgs.nixlore.dev>
References: <580590@nixpkgs.nixlore.dev> <580590.patch.75680aeff052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580590#discussion_r4415759919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
> @@ -30,9 +34,33 @@ buildPythonPackage (finalAttrs: {
> [...]
>  
> -  # mosts tests fail in the nix sandbox with:
> -  #  GLX is not supported
> -  doCheck = false;
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +  nativeCheckInputs = [
> +    xvfb
> +    mesa.llvmpipeHook

That hook is new to me
