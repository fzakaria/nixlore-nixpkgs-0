From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: add patch for package-lock.json
Date: Mon, 13 Jul 2026 07:09:57 +0000
Message-ID: <540955.rc3568664358@nixpkgs.nixlore.dev>
In-Reply-To: <540955.patch.bed958b104e3@nixpkgs.nixlore.dev>
References: <540955@nixpkgs.nixlore.dev> <540955.patch.bed958b104e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540955#discussion_r3568664358
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -36,7 +36,11 @@ buildNpmPackage (finalAttrs: {
>    ]
>    ++ lib.optional stdenv.hostPlatform.isDarwin cctools.libtool;
>  
> -  npmDepsHash = "sha256-DvQM9Kr9Hc7/1OEZadZ1GvpAjfRmbdIcA6UDuFBQ+vo=";
> +  patches = [
> +    ./npm-lock-fix-3.1.0.patch

As we don't modify this patch, let's fetch it instead to not bloat the nixexpr.tar channel size.

```suggestion
    (fetchpatch2 {
        url = "https://github.com/the-draupnir-project/Draupnir/commit/4e63164046153c656050c6d0a325c79f1492153a.patch?full_index=1";
        hash = "";
     })
```
