From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.stable: 2.31.4 -> 2.34.6
Date: Fri, 03 Apr 2026 20:43:13 +0000
Message-ID: <505121.rc3034320382@nixpkgs.nixlore.dev>
In-Reply-To: <505121.patch.0ca69b06507c@nixpkgs.nixlore.dev>
References: <505121@nixpkgs.nixlore.dev> <505121.patch.0ca69b06507c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505121#discussion_r3034320382
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
> @@ -62,10 +62,10 @@ mkMesonExecutable (finalAttrs: {
> [...]
>            {
>              meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
> -            buildInputs = [
> +            nativeBuildInputs = [
>                writableTmpDirAsHomeHook
>              ]
> -            ++ lib.optional (lib.versionAtLeast version "2.34pre") openssl;
> +            ++ lib.optional (lib.versionAtLeast version "2.34pre") (lib.getBin openssl);

```suggestion
            ++ lib.optionals (lib.versionAtLeast version "2.34pre") [
            (lib.getBin openssl)
   ];
```
