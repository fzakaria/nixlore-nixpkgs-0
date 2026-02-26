From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Thu, 26 Feb 2026 16:37:29 +0000
Message-ID: <485812.rc2860072036@nixpkgs.nixlore.dev>
In-Reply-To: <485812.rc2800992104@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev> <485812.rc2800992104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#discussion_r2860072036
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

Since the PR has been merged, I've dropped the commit with the change to the ant wrapper
