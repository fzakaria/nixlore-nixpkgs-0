From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Sat, 12 Sep 2026 15:56:32 +0000
Message-ID: <541907.rc3996747591@nixpkgs.nixlore.dev>
In-Reply-To: <541907.patch.5a4b81602a89@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev> <541907.patch.5a4b81602a89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#discussion_r3996747591
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -236,10 +254,11 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
>    nativeBuildInputs = [
>      cmake
> -    llvmPackages.llvm.dev
>      makeWrapper
>      python3Packages.wrapPython
>    ]
> +  ++ lib.optional oneapiSupport addDriverRunpath
> +  ++ lib.optional (!oneapiSupport) llvmPackages.llvm.dev

I'm also thinking that this should be moved to `buildInputs`, but that can be part of a `strictDeps` refactor ~~later on.~~ or maybe now since CI is flagging it
