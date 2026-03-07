From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Sat, 07 Mar 2026 16:33:07 +0000
Message-ID: <497181.rc2900032265@nixpkgs.nixlore.dev>
In-Reply-To: <497181.patch.624509126271@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev> <497181.patch.624509126271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#discussion_r2900032265
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib/pkl-lsp}
> +    cp build/libs/pkl-lsp-*.jar $out/lib/pkl-lsp/pkl-lsp.jar
> +
> +    makeWrapper ${lib.getExe jdk} $out/bin/pkl-lsp \
> +      --add-flags "-jar $out/lib/pkl-lsp/pkl-lsp.jar"

nit

```suggestion
    install -D build/libs/pkl-lsp-${finalAttrs.version}.jar $out/lib/pkl-lsp/pkl-lsp.jar

    makeWrapper ${lib.getExe' jdk "java"} $out/bin/pkl-lsp \
      --add-flags "-jar $out/lib/pkl-lsp/pkl-lsp.jar"
```
