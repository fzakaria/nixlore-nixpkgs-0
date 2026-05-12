From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 03:00:29 +0000
Message-ID: <515614.rc3223426428@nixpkgs.nixlore.dev>
In-Reply-To: <515614.patch.59edd93aa956@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.patch.59edd93aa956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3223426428
X-GitHub-Login: eclairevoyant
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

Why not fetch https://github.com/pantoniou/libfyaml/commit/24b18e7363b336962fe160c1dc05ca57ba95783c directly? We want to avoid vendoring patches unless they're still unmerged upstream.
