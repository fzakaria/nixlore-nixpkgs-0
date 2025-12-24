From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Wed, 24 Dec 2025 10:06:41 +0000
Message-ID: <470774.rc2645328894@nixpkgs.nixlore.dev>
In-Reply-To: <470774.rc2641620066@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.rc2641620066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2645328894
X-GitHub-Login: theCapypara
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

I think there wasn't ever really a reason to build this inside the build dir. A tempdir for this is fine, it doesn't really matter where we build. So if this increases compatibility with some systems I'd say it's fine.
