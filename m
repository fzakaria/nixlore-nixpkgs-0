From: "Kynson" <Kynson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkcs11-provider: Fails to build on aarch64-darwin
Date: Sun, 01 Mar 2026 14:52:16 +0000
Message-ID: <473552.c3980144534@nixpkgs.nixlore.dev>
In-Reply-To: <473552@nixpkgs.nixlore.dev>
References: <473552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473552#issuecomment-3980144534
X-GitHub-Login: Kynson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I faced the same problem recently and I worked around this by using an overlay for `kryoptic` (which pkcs11-provider depends on) and skipping `valgrind` (as it is marked as broken, I found this after using the overlay to clear the `glibc` error mentioned above):

```nix
{ lib, pkgs, ... }: {
  nixpkgs.overlays = [
    (final: prev: {
      kryoptic = prev.kryoptic.overrideAttrs (oldAttrs: {
        env = {
          LIBCLANG_PATH = "${lib.getLib pkgs.clang.cc}/lib";
        };
      });
    })
  ];
}
```

Override the `nativeCheckInput` for `pkcs11-provider`:
```nix
pkgs.pkcs11-provider.overrideAttrs (finalAttrs: previousAttrs: {
    # Valgrind is broken on MacOS
    nativeCheckInputs = builtins.filter 
      (pkg: pkg.name != pkgs.valgrind.name) 
      previousAttrs.nativeCheckInputs;
  });
```

**Note:** I am on the unstable branch, which comes with `kryoptic` v1.4.0. This might break something that I am not aware of (although it built) and there might be a better way to do so instead of completely removing it (I am not familiar with how `kryoptic` is built).
