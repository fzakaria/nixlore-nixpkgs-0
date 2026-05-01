From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Fri, 01 May 2026 10:53:36 +0000
Message-ID: <514964.rc3172933963@nixpkgs.nixlore.dev>
In-Reply-To: <514964.patch.8281160d1586@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev> <514964.patch.8281160d1586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#discussion_r3172933963
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -33,17 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # https://bugs.astron.com/view.php?id=622
> -    # https://bugs.astron.com/view.php?id=638
> -    #
> -    # are resolved. See also description of the 1st bug here:
> -    #
> -    # https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2881163359
> -    ./32-bit-time_t.patch
> +    # Fixes `cat archive.zip | file -` just showing a generic "data" type

```suggestion
    # Fixes `cat archive.zip | file -` just showing a generic "data" type. See:
    # - https://bugs.astron.com/view.php?id=764
    # - https://github.com/file/file/commit/12b76648185104ce9118d8b5fa57aa34a77ad084
    # Vendored patch because using fetchpatch is impossible for a package in
    # this part of the bootstrap chain.
```
