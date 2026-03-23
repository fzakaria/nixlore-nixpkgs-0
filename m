From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle-lsp-plugin: init at 0.3.8
Date: Mon, 23 Mar 2026 06:08:24 +0000
Message-ID: <502397.rc2973065874@nixpkgs.nixlore.dev>
In-Reply-To: <502397.patch.a51b7a398aed@nixpkgs.nixlore.dev>
References: <502397@nixpkgs.nixlore.dev> <502397.patch.a51b7a398aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502397#discussion_r2973065874
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/souffle-lsp-plugin/package.nix b/pkgs/by-name/so/souffle-lsp-plugin/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mkdir -p "$out/bin"
> +
> +    cp build/libs/Souffle_Ide_Plugin-1.0-SNAPSHOT.jar "$out/share/java"
> +
> +    # Execute the lsp with a wrapped java
> +    makeWrapper "${jdk}/bin/java" $out/bin/souffle-lsp \
> +      --add-flags "-jar $out/share/java/Souffle_Ide_Plugin-1.0-SNAPSHOT.jar" \
> +      --set JAVA_HOME "${jdk}/lib/openjdk"

```suggestion
    runHook preInstall

    install -Dm644 build/libs/Souffle_Ide_Plugin-1.0-SNAPSHOT.jar \
      --target-directory="$out"/share/java

    makeWrapper ${lib.getExe' jdk "java"} "$out"/bin/souffle-lsp \
      --add-flags "-jar $out/share/java/Souffle_Ide_Plugin-1.0-SNAPSHOT.jar" \
      --set JAVA_HOME "${jdk}/lib/openjdk"

    runHook postInstall
```

Cleanup
