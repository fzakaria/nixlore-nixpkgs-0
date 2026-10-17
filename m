From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebase-memory-mcp: 0.11.0 -> 0.12.0
Date: Sat, 17 Oct 2026 08:01:11 +0000
Message-ID: <574836.rc4301979240@nixpkgs.nixlore.dev>
In-Reply-To: <574836.rc4301978823@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev> <574836.rc4301978823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836#discussion_r4301979240
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix
> @@ -62,9 +108,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # The Nix-built core and providers retain their Nix store RUNPATHs for their
> +    # own dependency closures.
> +    rm -f "$onnxruntimeNodeDir"/libonnxruntime*.so*
> +    for library in ${onnxruntime}/lib/libonnxruntime*.so*; do
> +      ln -s "$library" "$onnxruntimeNodeDir/$(basename "$library")"
> +    done
> +  '';
> +

Only `onnxruntime-web` seems to be imported in `graph-ui`, and it is better to use `buildInputs` I think
