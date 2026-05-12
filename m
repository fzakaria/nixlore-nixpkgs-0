From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 12:25:39 +0000
Message-ID: <515614.rc3226341865@nixpkgs.nixlore.dev>
In-Reply-To: <515614.rc3223426428@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.rc3223426428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3226341865
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfyaml/package.nix b/pkgs/by-name/li/libfyaml/package.nix
> @@ -25,10 +25,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-0YfOqdqHdELFMqr52TDAC3BNFLkcuxvuJY5b9yZ7NFk=";
> +    })
>      (fetchpatch {
>        url = "https://github.com/pantoniou/libfyaml/commit/9192deaac095f9881cc1e5756dede683f36b09d6.diff";
>        hash = "sha256-cNL9wQtxIRg/ShZLJP4qHYNFRrYo9kRG+/U+3FiUeaI=";
>      })
> +    # Fixing the pthread issues
> +    ./pthread-darwin.patch

@philocalyst For what it's worth, while I do agree with the general idea that beyond a certain point it becomes more trouble than it's worth to pull in upstream patches (e.g. if it'd require _both_ a `fetchpatch` _and_ a custom patch on top of that), I think that in this case pulling in the two upstream patches is preferable.

I would also say that, in such cases where it may be better to just use a custom patch, it'd still be good to link directly to the upstream patch with a code comment explaining why we're not using `fetchpatch` for it, rather than just having that in the PR thread.

I'll defer to @eclairevoyant though.
