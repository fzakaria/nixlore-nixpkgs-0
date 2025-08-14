From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Thu, 14 Aug 2025 06:05:39 +0000
Message-ID: <433363.rc2275574798@nixpkgs.nixlore.dev>
In-Reply-To: <433363.patch.2eb7d7cae355@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.patch.2eb7d7cae355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2275574798
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    # Copy the compiled JAR file to the output's lib directory
> +    cp ohsome-planet-cli/target/ohsome-planet.jar $out/lib/ohsome-planet.jar
> +
> +    # Use makeWrapper to create an executable script in $out/bin.
> +    # This script will call java with the correct JAR file.
> +    makeWrapper ${jdk}/bin/java $out/bin/ohsome-planet \
> +      --add-flags "-jar $out/lib/ohsome-planet.jar"

```suggestion
    install -D ohsome-planet-cli/target/ohsome-planet.jar --target-directory=$out/lib
    makeWrapper ${lib.getExe' jdk "java"} $out/bin/ohsome-planet \
      --add-flags "-jar $out/lib/ohsome-planet.jar"
```

Cleanup
