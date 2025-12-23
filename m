From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Tue, 23 Dec 2025 01:01:27 +0000
Message-ID: <470774.rc2641630977@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2641630977
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -290,8 +277,8 @@ stdenvNoCC.mkDerivation rec {
>    configurePhase = ''
>      runHook preConfigure
>  
> -    ln -s "$repo"/.m2 /build/.m2
> -    export JPS_BOOTSTRAP_COMMUNITY_HOME=/build/source
> +    ln -s "$repo"/.m2 ../.m2
> +    export JPS_BOOTSTRAP_COMMUNITY_HOME=$(pwd)

IIUC, it's slightly better to use `$PWD` instead of `$(pwd)`? Not important.
