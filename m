From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: fix build with structuredAttrs
Date: Sun, 14 Dec 2025 14:52:26 +0000
Message-ID: <470700.rc2617205934@nixpkgs.nixlore.dev>
In-Reply-To: <470700.patch.c16e8406a025@nixpkgs.nixlore.dev>
References: <470700@nixpkgs.nixlore.dev> <470700.patch.c16e8406a025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470700#discussion_r2617205934
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
> @@ -42,7 +42,10 @@ python27.pkgs.buildPythonApplication {
>    ];
>  
>    makeWrapperArgs = [
> -    "--prefix PATH : ${lib.makeBinPath [ gawk ]}"
> +    "--prefix"
> +    "PATH"
> +    ":"
> +    "${lib.makeBinPath [ gawk ]}"

This should work, too:

```suggestion
    (lib.makeBinPath [ gawk ])
```
