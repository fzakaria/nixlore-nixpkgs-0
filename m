From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: split patchelf invocation for non-PIE binary
Date: Sun, 01 Nov 2026 09:31:44 +0000
Message-ID: <581673.rc4434916455@nixpkgs.nixlore.dev>
In-Reply-To: <581673.patch.b66b7a99e165@nixpkgs.nixlore.dev>
References: <581673@nixpkgs.nixlore.dev> <581673.patch.b66b7a99e165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581673#discussion_r4434916455
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
> @@ -142,10 +142,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}" \
> -      $out/bin/anydesk
> +    # AnyDesk ships a non-PIE (ET_EXEC) binary. Passing both --set-interpreter
> +    # and --set-rpath in a single patchelf invocation corrupts its program
> +    # headers, so the result crashes with SIGSEGV in the dynamic loader.
> +    # Patch the RPATH and the interpreter in two separate passes instead.
> +    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}" $out/bin/anydesk
> +    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/anydesk

nit: let's move the comment out of the bash part so it does not bloat the derivation.
```suggestion
  # AnyDesk ships a non-PIE (ET_EXEC) binary. Passing both --set-interpreter
  # and --set-rpath in a single patchelf invocation corrupts its program
  # headers, so the result crashes with SIGSEGV in the dynamic loader.
  # Patch the RPATH and the interpreter in two separate passes instead.
  postFixup = ''
    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}" $out/bin/anydesk
    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/anydesk
```
