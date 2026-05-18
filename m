From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Mon, 18 May 2026 16:12:37 +0000
Message-ID: <519802.rc3260386961@nixpkgs.nixlore.dev>
In-Reply-To: <519802.rc3260329196@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.rc3260329196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3260386961
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -181,8 +195,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  );
> +
>    postInstall = ''
> -    wrapProgram "$out/bin/M2" \
> +    substituteInPlace "$out/bin/M2" \
> +      --replace-fail "/bin/sh" "${runtimeShell}"
> +
> +    wrapProgram "$out/bin/M2-binary" \

Indeed:

```
ForeignFunctions
================
/bin/sh: brew: command not found
 -- capturing check(0, "ForeignFunctions")    -- .128942s elapsed
 -- capturing check(1, "ForeignFunctions")    -- .116472s elapsed
 -- capturing check(2, "ForeignFunctions")    -- .115215s elapsed
 -- capturing check(3, "ForeignFunctions")    -- .11674s elapsed
 -- capturing check(4, "ForeignFunctions")    -- .116956s elapsed
 -- capturing check(5, "ForeignFunctions")    -- .115762s elapsed
 -- capturing check(6, "ForeignFunctions")    -- .115241s elapsed
 -- capturing check(7, "ForeignFunctions")    -- .115825s elapsed
 -- capturing check(8, "ForeignFunctions")    -- .126271s elapsed
```
