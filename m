From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocq-core: update repo, build coq-core and coqide-server
Date: Mon, 06 Jul 2026 11:04:34 +0000
Message-ID: <537939.rc3528339211@nixpkgs.nixlore.dev>
In-Reply-To: <537939.patch.9a45892a98f8@nixpkgs.nixlore.dev>
References: <537939@nixpkgs.nixlore.dev> <537939.patch.9a45892a98f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537939#discussion_r3528339211
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
> @@ -157,22 +161,18 @@ let
> [...]
>      createFindlibDestdir = true;
>  
> -    buildPhase = ''
> -      runHook preBuild
> -      make dunestrap
> -      dune build -p rocq-runtime,rocq-core -j $NIX_BUILD_CORES
> -      runHook postBuild
> -    '';

Why did you remove the `buildPhase`? I have no idea what the default build phase would do in this case, but it seems very unlikely that it would be precisely to build what you need (and nothing more) for the `dune install` command.
