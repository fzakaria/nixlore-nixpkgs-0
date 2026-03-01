From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpmml-statsmodels: init at 1.3.13
Date: Sun, 01 Mar 2026 00:40:39 +0000
Message-ID: <495154.rc2868076120@nixpkgs.nixlore.dev>
In-Reply-To: <495154.patch.0f73a5fd9aa3@nixpkgs.nixlore.dev>
References: <495154@nixpkgs.nixlore.dev> <495154.patch.0f73a5fd9aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495154#discussion_r2868076120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpmml-statsmodels/package.nix b/pkgs/by-name/jp/jpmml-statsmodels/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    mkdir -p "$out/share/java" "$out/bin"
> +    install -Dm444 \
> +      pmml-statsmodels-example/target/pmml-statsmodels-example-executable-${version}.jar \
> +      "$out/share/java/${pname}.jar"
> +
> +    makeBinaryWrapper ${jre_headless}/bin/java "$out/bin/jpmml-statsmodels" \
> +      --add-flags "-jar $out/share/java/${pname}.jar"

```suggestion
      "$out/share/java/jpmml-statsmodels.jar"

    makeBinaryWrapper ${jre_headless}/bin/java "$out/bin/jpmml-statsmodels" \
      --add-flags "-jar $out/share/java/jpmml-statsmodels.jar"
```
