From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: fix wrapper to not pass blank library path
Date: Sun, 29 Mar 2026 20:15:58 +0000
Message-ID: <500759.rc3006716881@nixpkgs.nixlore.dev>
In-Reply-To: <500759.patch.97c99a946dac@nixpkgs.nixlore.dev>
References: <500759@nixpkgs.nixlore.dev> <500759.patch.97c99a946dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500759#discussion_r3006716881
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
> @@ -66,9 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      LOCALCLASSPATH="\$ANT_HOME/lib/ant-launcher.jar\''${LOCALCLASSPATH:+:}\$LOCALCLASSPATH"
>  
> -    exec \$NIX_JVM \$NIX_ANT_OPTS \$ANT_OPTS -classpath "\$LOCALCLASSPATH" \
> -        -Dant.home=\$ANT_HOME -Dant.library.dir="\$ANT_LIB" \
> -        org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \
> +    if [ -n "$ANT_LIB" ]; then
> +        ANT_LIB_ARG="-Dant.library.dir=$ANT_LIB"
> +    fi

```suggestion
    if [ -n "\$ANT_LIB" ]; then
        ANT_LIB_ARG="-Dant.library.dir=\$ANT_LIB"
    fi
```

Otherwise you get a check like:
```
if [ -n "" ]; then
    ANT_LIB_ARG="-Dant.library.dir="
fi
```
