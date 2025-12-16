From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.10 -> 3.2.11
Date: Tue, 16 Dec 2025 21:13:23 +0000
Message-ID: <468782.rc2624757718@nixpkgs.nixlore.dev>
In-Reply-To: <468782.patch.6661f558440b@nixpkgs.nixlore.dev>
References: <468782@nixpkgs.nixlore.dev> <468782.patch.6661f558440b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468782#discussion_r2624757718
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
> @@ -1,73 +1,65 @@
> [...]
>      dart-sass
> -    fixup-yarn-lock
> -    nodejs
>      makeWrapper
> -    copyDesktopItems
> +    nodejs
> +    yarn-berry
> +    #yarn-berry.yarnBerryConfigHook

When it's commented out, the build fails:
```console
       > Running phase: buildPhase
       > patching script interpreter paths in node_modules/
       > find: 'node_modules/': No such file or directory
       > substitute(): ERROR: file 'node_modules/sass-embedded/dist/lib/src/compiler-path.js' does not exist
```

```suggestion
    yarn-berry.yarnBerryConfigHook
```
