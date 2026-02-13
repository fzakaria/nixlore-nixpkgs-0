From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Fri, 13 Feb 2026 20:10:35 +0000
Message-ID: <485812.rc2805912506@nixpkgs.nixlore.dev>
In-Reply-To: <485812.rc2800992104@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev> <485812.rc2800992104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#discussion_r2805912506
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
> @@ -66,9 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      LOCALCLASSPATH="\$ANT_HOME/lib/ant-launcher.jar\''${LOCALCLASSPATH:+:}\$LOCALCLASSPATH"
>  
> -    exec \$NIX_JVM \$NIX_ANT_OPTS \$ANT_OPTS -classpath "\$LOCALCLASSPATH" \
> -        -Dant.home=\$ANT_HOME -Dant.library.dir="\$ANT_LIB" \
> -        org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \
> +    if [ -n "$ANT_LIB" ]; then

I see. Currently this is somewhat needed to have the build working so, while #364094 isn't merged, it may be better to have this fix or cherry pick the PR commit.
I can easily drop the wrapper patch commit once the ant wrapper PR gets merged.

It turns out that the ant launcher doesn't check if `ant.library.dir` is empty, so it makes a `java.io.File` with an empty path, that, prior to Java 25 would fail the .exists check, but resolves to the home directory on Java 25. I wasn't able to exactly pin what change did it, but it may have been [this commit](https://github.com/magicus/jdk/commit/e5cb78cc88761cd27964e9fe77fc9c6f9073e888), which drops the use of LFS64 in JDK libs
