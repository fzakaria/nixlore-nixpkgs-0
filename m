From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 28 Jan 2026 19:09:50 +0000
Message-ID: <483099.rc2738148756@nixpkgs.nixlore.dev>
In-Reply-To: <483099.patch.fbbca38ddee3@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.patch.fbbca38ddee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2738148756
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -1,30 +1,309 @@
> [...]
> +    mkdir -p app/xulrunner/
> +    if ${lib.boolToString stdenv.targetPlatform.isDarwin}; then
> +      cp -r '${firefox-esr-140-unwrapped}/Applications/Firefox ESR.app' app/xulrunner/Firefox.app
> +    else
> +      cp -r '${firefox-esr-140-unwrapped}/lib/firefox' app/xulrunner/firefox-${stdenv.targetPlatform.parsed.kernel.name}-${
> +        lib.replaceString "aarch64" "arm64" stdenv.targetPlatform.parsed.cpu.name
> +      }
> +    fi

```suggestion
  ''
  + lib.optionalString stdenv.targetPlatform.isDarwin ''
    cp -r "${firefox-esr-140-unwrapped}/Applications/Firefox ESR.app" app/xulrunner/Firefox.app
  ''
  + lib.optionalString (!stdenv.targetPlatform.isDarwin) ''
    cp -r "${firefox-esr-140-unwrapped}/lib/firefox" "app/xulrunner/firefox-${stdenv.targetPlatform.parsed.kernel.name}-${
      lib.replaceString "aarch64" "arm64" stdenv.targetPlatform.parsed.cpu.name
    }"
  ''
  + ''
```
