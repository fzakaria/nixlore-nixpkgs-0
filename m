From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Sun, 15 Feb 2026 12:40:27 +0000
Message-ID: <488333.rc2809221369@nixpkgs.nixlore.dev>
In-Reply-To: <488333.rc2803943743@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev> <488333.rc2803943743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#discussion_r2809221369
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  python3,
> +  python3Packages,
> +  gitUpdater,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {

This does not seem to work...
```
error:
       … while calling the 'abort' builtin
         at /nix/store/2rpnmxpcjy62yqs8fw0vnmq2y46iidx3-source/lib/customisation.nix:340:7:
          339|     else
          340|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          341|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "buildPythonApplication" at /nix/store/2rpnmxpcjy62yqs8fw0vnmq2y46iidx3-source/pkgs/by-name/ma/markitdown-mcp/package.nix:2'
┏━ 1 Errors:
┃ error:
┃        … while calling the 'abort' builtin
┃          at /nix/store/2rpnmxpcjy62yqs8fw0vnmq2y46iidx3-source/lib/customisation.nix:340:7:
┃           339|     else
┃           340|       abort "lib.customisation.callPackageWith: ${error}";
┃              |       ^
┃           341|
┃
┃        error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Functi…
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 13:38:30 after 13s
```
