From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol: init at 0.17
Date: Thu, 07 Aug 2025 04:09:39 +0000
Message-ID: <431582.rc2258967185@nixpkgs.nixlore.dev>
In-Reply-To: <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
References: <431582@nixpkgs.nixlore.dev> <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431582#discussion_r2258967185
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook preInstall
> +
> +    ls -al jol-cli/target/jol-cli.jar
> +    mkdir -p $out/bin $out/share/jol
> +    install -Dm644 jol-cli/target/jol-cli.jar $out/share/jol-cli/jol-cli.jar
> +
> +    makeWrapper ${jre_minimal}/bin/java $out/bin/jol-cli \
> +      --add-flags "-jar $out/share/jol-cli/jol-cli.jar"

```suggestion
    install -Dm644 jol-cli/target/jol-cli.jar $out/share/jol-cli/jol-cli.jar

    makeWrapper ${lib.getExe' jre_minimal "java"} $out/bin/jol-cli \
      --add-flags "-jar $out/share/jol-cli/jol-cli.jar"
```
