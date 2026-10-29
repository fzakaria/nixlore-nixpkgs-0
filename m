From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopengl: fix runtimeLibs, enable checks on linux
Date: Thu, 29 Oct 2026 19:14:38 +0000
Message-ID: <580590.rc4416813169@nixpkgs.nixlore.dev>
In-Reply-To: <580590.rc4415759919@nixpkgs.nixlore.dev>
References: <580590@nixpkgs.nixlore.dev> <580590.rc4415759919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580590#discussion_r4416813169
X-GitHub-Login: pbsds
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

A rare event being able to show _you_ something new in nixpkgs :tada: :partying_face:
