From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Sun, 26 Apr 2026 18:47:39 +0000
Message-ID: <513735.rc3143961837@nixpkgs.nixlore.dev>
In-Reply-To: <513735.patch.8448ce8fcfb9@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.patch.8448ce8fcfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3143961837
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
> @@ -23,6 +23,8 @@
>    buildDocs ? true,
>    buildMan ? true,
>    buildTests ? true,
> +  # see llvm derivation
> +  enablePFM ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch,

```suggestion
  withPfm ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch,
```
Although there is no strong rules about this naming, I think that this one is more common.
