From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax99100: 1.8.0 -> 2.3.0
Date: Fri, 14 Nov 2025 08:40:45 +0000
Message-ID: <459500.rc2526487293@nixpkgs.nixlore.dev>
In-Reply-To: <459500.patch.2c79712b3633@nixpkgs.nixlore.dev>
References: <459500@nixpkgs.nixlore.dev> <459500.patch.2c79712b3633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459500#discussion_r2526487293
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ax99100/default.nix b/pkgs/os-specific/linux/ax99100/default.nix
> @@ -60,6 +39,8 @@ stdenv.mkDerivation {
>      platforms = lib.platforms.linux;
>  
>      # Older Linux versions need more patches to work.
> -    broken = lib.versionOlder kernel.version "5.4.0";
> +    # Newer Linux versions switched from a ring buffer to fifo for serial,
> +    # which would require a lot of patching: see Linux commit https://github.com/torvalds/linux/commit/1788cf6a91d9fa9aa61fc2917afe192c23d67f6a.
> +    broken = (lib.versionOlder kernel.version "5.4.0") || (lib.versionAtLeast kernel.version "6.10");

```suggestion
    broken = (kernel.kernelOlder "5.4.0") || (kernel.kernelAtLeast "6.10");
```
