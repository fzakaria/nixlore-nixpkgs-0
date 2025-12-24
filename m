From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Wed, 24 Dec 2025 21:35:24 +0000
Message-ID: <470774.rc2646279203@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2646279203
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
> +      ant -Duser.home=${jpsRepo} -Dbuild.dir=$BUILD_HOME -f jps-bootstrap-classpath.xml

And here:


```suggestion
      ant -Duser.home=${jpsRepo} -Dbuild.dir="$BUILD_HOME" -f jps-bootstrap-classpath.xml
```

(Incidentally, I tend to avoid quoting around `${}` path/drv interpolations; they should always produce a shell-safe path and adding unnecessary quotes can confuse some syntax highlighting. If you ever did need to interpolate unsafe input, the correct approach would be to use something like `lib.escapeShellArg`, derivation args, etc.)
