From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: patch for doctest numeric tolerance
Date: Sat, 01 Aug 2026 20:37:45 +0000
Message-ID: <548190.rc3696580523@nixpkgs.nixlore.dev>
In-Reply-To: <548190.patch.e7b0f88c94ef@nixpkgs.nixlore.dev>
References: <548190@nixpkgs.nixlore.dev> <548190.patch.e7b0f88c94ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548190#discussion_r3696580523
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -100,6 +100,13 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/sagemath/sage/commit/24c9605a770b2419cd401bf6c8780bb4be923244.patch?full_index=1";
>        hash = "sha256-68w2HWLR6mb13BWi5Fb6SfPAqPbdJrns0l5T6SoMqNI=";
>      })
> +
> +    # SVD reconstruction differs by one machine epsilon on Darwin arm64.

```suggestion
    # https://github.com/sagemath/sage/pull/42612
```
so people can easily find the upstream PR (also, I think one machine epsilon would be a bit smaller than 1e-15).
