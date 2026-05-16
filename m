From: "hetraeus" <hetraeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morphe-cli: init at 1.9.0
Date: Sat, 16 May 2026 15:27:51 +0000
Message-ID: <486632.rc3253012209@nixpkgs.nixlore.dev>
In-Reply-To: <486632.rc3251753275@nixpkgs.nixlore.dev>
References: <486632@nixpkgs.nixlore.dev> <486632.rc3251753275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486632#discussion_r3253012209
X-GitHub-Login: hetraeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-cli/package.nix b/pkgs/by-name/mo/morphe-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$prefix/bin" "$out/share/doc/${finalAttr.pname}"
> +
> +    makeWrapper ${jre}/bin/java $out/bin/morphe-cli \

Thanks for the review! jre_minimal makes morphe-cli crash with this message:
```
Exception in thread "main" java.lang.NoClassDefFoundError: java/util/logging/Logger
	at app.morphe.library.logging.Logger.<clinit>(Logger.kt:21)
	at app.morphe.MorpheLauncherKt.main(MorpheLauncher.kt:15)
Caused by: java.lang.ClassNotFoundException: java.util.logging.Logger
	at java.base/jdk.internal.loader.BuiltinClassLoader.loadClass(BuiltinClassLoader.java:641)
	at java.base/jdk.internal.loader.ClassLoaders$AppClassLoader.loadClass(ClassLoaders.java:188)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:526)
	... 2 more
```
So I kept jre
