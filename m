From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Fri, 08 May 2026 14:29:20 +0000
Message-ID: <515614.rc3209334617@nixpkgs.nixlore.dev>
In-Reply-To: <515614.patch.59edd93aa956@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.patch.59edd93aa956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3209334617
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfyaml/package.nix b/pkgs/by-name/li/libfyaml/package.nix
> @@ -25,9 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      url = "https://github.com/pantoniou/libfyaml/commit/1026d76850909dc9b1c5f95b8cd94e865a313fd5.diff";
> +      hash = "sha256-0YfOqdqHdELFMqr52TDAC3BNFLkcuxvuJY5b9yZ7NFk=";
> +    })
> +    # Backport, autoconf thread probe leaking
>      (fetchpatch {
>        url = "https://github.com/pantoniou/libfyaml/commit/9192deaac095f9881cc1e5756dede683f36b09d6.diff";
> -      hash = "sha256-cNL9wQtxIRg/ShZLJP4qHYNFRrYo9kRG+/U+3FiUeaI=";
> +      hash = "sha256-E9+MoqtES020AmXmwoaIYSlMfa7kGI7FEXKalXwbdNk=";

> Hmm, I see that the patch I was mentioning is already included, but you changed its hash. This causes hash mismatch for me.

> I'm not sure why you needed to change the hash.

I'm getting the same hash mismatch as @wentasah.

```suggestion
      hash = "sha256-cNL9wQtxIRg/ShZLJP4qHYNFRrYo9kRG+/U+3FiUeaI=";
```
