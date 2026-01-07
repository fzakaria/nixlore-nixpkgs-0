From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 07 Jan 2026 21:56:20 +0000
Message-ID: <435169.rc2670197981@nixpkgs.nixlore.dev>
In-Reply-To: <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2670197981
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/lib/kotlin-lsp
> +    cp -r * $out/lib/kotlin-lsp
> +    chmod +x $out/lib/kotlin-lsp/jre/bin/java
> +    chmod +x $out/lib/kotlin-lsp/kotlin-lsp.sh
> +    ln -s $out/lib/kotlin-lsp/kotlin-lsp.sh $out/bin/kotlin-lsp

I had to make the following adjustments because the paths are different for macOS:

```suggestion
    find $out -name java -exec chmod +x {} \;
    find $out -name kotlin-lsp.sh -exec chmod +x {} \; -exec ln -s {} $out/bin/kotlin-lsp \;
```
