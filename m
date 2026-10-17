From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebase-memory-mcp: 0.11.0 -> 0.12.0
Date: Sat, 17 Oct 2026 10:30:14 +0000
Message-ID: <574836.rc4302355190@nixpkgs.nixlore.dev>
In-Reply-To: <574836.rc4301978823@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev> <574836.rc4301978823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836#discussion_r4302355190
X-GitHub-Login: attilaolah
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

Yeah I think I got confused by the whole ONNX setup here. Clearly this is only for the Web UI so no shared libraries should be necessary at runtime. Well, "clearly" in hindsight :)

Thanks for the suggestions, I'm linking it now, then I'll retry with WebGPU which I am hoping would trigger the ONNX paths in the browser.
