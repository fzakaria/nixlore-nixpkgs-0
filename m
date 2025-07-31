From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix build for musl
Date: Thu, 31 Jul 2025 15:37:04 +0000
Message-ID: <429585.rc2245741318@nixpkgs.nixlore.dev>
In-Reply-To: <429585.patch.9966b01fc7b4@nixpkgs.nixlore.dev>
References: <429585@nixpkgs.nixlore.dev> <429585.patch.9966b01fc7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429585#discussion_r2245741318
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
> @@ -24,6 +24,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-hX5u+AD+qiu0V4+8gQIUvl08iLBy6lPFOEczqWVzcyk=";
>    };
>  
> +  patches = [

I want to get the comment right, if the previous one is too ambiguous.

```suggestion
  patches = [
    # 2025-07-31: Fix logging to stdout to fix building on musl. This is a part of the fuse2fs patchset, not upstream yet.
    # https://git.kernel.org/cgit/linux/kernel/git/djwong/e2fsprogs.git/log/?h=fuse2fs-fixes
```
