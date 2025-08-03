From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol-cli: init at 0.17
Date: Sun, 03 Aug 2025 21:08:44 +0000
Message-ID: <430726.rc2250136668@nixpkgs.nixlore.dev>
In-Reply-To: <430726.patch.d5144089f445@nixpkgs.nixlore.dev>
References: <430726@nixpkgs.nixlore.dev> <430726.patch.d5144089f445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430726#discussion_r2250136668
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol-cli/package.nix b/pkgs/by-name/jo/jol-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/libexec
> +    mkdir -p $out/bin
> +    cp $src $out/libexec/${finalAttrs.jarName}
> +
> +    makeWrapper "${jre_headless}/bin/java" $out/bin/jol-cli \
> +      --add-flags "-jar $out/libexec/${finalAttrs.jarName}"

```suggestion
      --add-flags "-jar $out/libexec/${finalAttrs.jarName}"
    runHook postInstall
```
