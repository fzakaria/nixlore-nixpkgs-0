From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Wed, 24 Dec 2025 21:31:26 +0000
Message-ID: <470774.rc2646276103@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2646276103
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -169,16 +152,17 @@ let
> [...]
>      installPhase = ''
>        runHook preInstall
>  
>        mkdir -p $out/share/java/
> -      cp /build/out/jps-bootstrap.classes.jar $out/share/java/jps-bootstrap.jar
> -      cp -r /build/out/jps-bootstrap.out.lib $out/share/java/jps-bootstrap-classpath
> +      cp $BUILD_HOME/jps-bootstrap.classes.jar $out/share/java/jps-bootstrap.jar
> +      cp -r $BUILD_HOME/jps-bootstrap.out.lib $out/share/java/jps-bootstrap-classpath

The same _whitespace in variable expansion_ nit applies here; we can probably assume `mktemp` returns something without whitespace, but robust bash would use `"$BUILD_HOME"` instead of `$BUILD_HOME`.
