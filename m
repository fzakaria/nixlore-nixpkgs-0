From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: re-introduce `nodejs.src`
Date: Wed, 25 Mar 2026 10:07:48 +0000
Message-ID: <501357.rc2987140202@nixpkgs.nixlore.dev>
In-Reply-To: <501357.patch.9e26436f7e5e@nixpkgs.nixlore.dev>
References: <501357@nixpkgs.nixlore.dev> <501357.patch.9e26436f7e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501357#discussion_r2987140202
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
> @@ -5,7 +5,10 @@
>  }:
>  symlinkJoin {
>    pname = "nodejs";
> -  inherit (nodejs-slim) version passthru meta;
> +  inherit (nodejs-slim) version meta;
> +  passthru = nodejs-slim.passthru // {
> +    src = nodejs-slim.src;

```suggestion
    inherit (nodejs-slim) src;
```
but I wonder if `src` deserves special treatment, there are many other attributes that one could want to access. wdyt of:
```suggestion
    slim = nodejs-slim;
```
