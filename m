From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix build for musl
Date: Thu, 31 Jul 2025 05:47:24 +0000
Message-ID: <429585.rc2244407997@nixpkgs.nixlore.dev>
In-Reply-To: <429585.patch.9966b01fc7b4@nixpkgs.nixlore.dev>
References: <429585@nixpkgs.nixlore.dev> <429585.patch.9966b01fc7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429585#discussion_r2244407997
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
> @@ -24,6 +24,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchurl {
> +      name = "musl.patch";
> +      url = "https://lore.kernel.org/linux-ext4/20250722194053.GO2672022@frogsfrogsfrogs/raw";
> +      hash = "sha256-8I5bBZB9VA8wHXYJc8f9xSVBs1cTzj+5+4fVY/Ojvxw=";
> +    })

I think we can use the git tree the author provided instead of the mailing list archive, and use `fetchpatch` here.

```suggestion
    # 2025-07-31: Fix building on musl. Remove when fuse2fs-fixes makes way to next release.
    # https://git.kernel.org/pub/scm/linux/kernel/git/djwong/e2fsprogs.git/log/?h=fuse2fs-fixes
    (fetchpatch {
      name = "0018-fuse2fs-fix-logging-redirection.patch";
      url = "https://git.kernel.org/pub/scm/linux/kernel/git/djwong/e2fsprogs.git/patch/?id=773b0f9f179e3fedcf8bd0f6cbfcdb1fed4c91a5";
      hash = "sha256-zZ7zmSMTwGyS3X3b/D/mVG0bV2ul5xtY5DJx9YUvQO8=";
    })
```
