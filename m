From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Tue, 23 Dec 2025 00:52:11 +0000
Message-ID: <470774.rc2641620066@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2641620066
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -169,16 +152,17 @@ let
>      buildPhase = ''
>        runHook preBuild
>  
> -      ant -Duser.home=${jpsRepo} -Dbuild.dir=/build/out -f jps-bootstrap-classpath.xml
> +      BUILD_HOME=$(mktemp -d)

This is fine, but feels like a bit of a workaround.

If you wanted to keep the old behaviour of writing files in the actual build-dir, you can use (e.g.) `pwd`, `$PWD`, `realpath .`, etc to get the _actual_ path to the build dir (usually `/build`).

If the issue was that the build dir is not writable, then a) that's odd and b) a temp dir should solve it.

If we only saw this issue on limited systems, it's possible it was a genuine out-of-diskspace error. If so, the issue is with the system not this derivation.
