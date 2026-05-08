From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Fri, 08 May 2026 07:03:06 +0000
Message-ID: <515825.rc3206918186@nixpkgs.nixlore.dev>
In-Reply-To: <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev> <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#discussion_r3206918186
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  makeBinaryWrapper,
> +  nodejs,

`makeBinaryWrapper` makes `makeWrapper` produce a compiled binary wrapper. For a Node.js entrypoint this is usually unnecessary build-time work; consider depending on `makeWrapper` instead (or relying on the default `npmInstallHook` wrapping) so the wrapper is a simple shell script and doesn’t require compiling C code during the build.
