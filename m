From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: improve overriding
Date: Sun, 12 Jul 2026 16:03:29 +0000
Message-ID: <538272.c4951839514@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272#issuecomment-4951839514
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt The most useful feature introduced in this PR is the `hash` overriding.

`pkgs.citations` is constructed with `stdenv.mkDerivation` with an attribute `cargoDeps` constructed with `rustPlatform.fetchCargoVendor`. The `src` attributes of `cargoDeps` is inherited from the main package's `finalAttrs.src`.

Suppose I would like to override it to use version `0.9.0` without modifying the Nix expression file directly, I'll do the following to obtain the source hash. Such functionality is provided by PR #463871

```console
nixpkgs_extend_builder on  HEAD (9144c6c) [$] 
❯ nix build --no-link --print-out-paths --impure --expr '
  (import ./. { }).citations.overrideAttrs (
    finalAttrs: previousAttrs:
    {
      version = "0.9.0";
      src = previousAttrs.src.overrideAttrs { hash = ""; };
    }
  )
'
error: hash mismatch in fixed-output derivation '/nix/store/7g8ga1gays22jhzdaysxp4fknp7k0bdc-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-oWRBJvf7EimxIwdsr11vsN5605nZ4p4LQ1tzx/ZiCrg=
error: Cannot build '/nix/store/wsx4qjxhjl27pdzx91jlp3w8psv3v29w-citations-0.9.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gfls2dknqmdwfn1hs3pis1abmw0f61jv-citations-0.9.0
error: Build failed due to failed dependency

```

Now we get the source hash `sha256-oWRBJvf7EimxIwdsr11vsN5605nZ4p4LQ1tzx/ZiCrg=` to override the `src` source FOD.

With this PR merged, we can obtain and override the `cargoDeps` hash the same way:

```console
nixpkgs_extend_builder on  HEAD (9144c6c) [$] took 3s 
❯ nix build --no-link --print-out-paths --impure --expr '
  (import ./. { }).citations.overrideAttrs (
    finalAttrs: previousAttrs:
    {
      version = "0.9.0";
      src = previousAttrs.src.overrideAttrs {
        hash = "sha256-oWRBJvf7EimxIwdsr11vsN5605nZ4p4LQ1tzx/ZiCrg=";
      };
      cargoDeps = previousAttrs.cargoDeps.overrideAttrs (
        previousAttrs:
        {
          vendorStaging = previousAttrs.vendorStaging.overrideAttrs {
            hash = "";
          };
        }
      );
    }
  )
'
error: hash mismatch in fixed-output derivation '/nix/store/w7597j1yjgafy184jr57by0cq9d8y8xk-cargo-deps-vendor-staging.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-FCrrZ9efzTsYleOzaBVjLpC+shgwLnvHfpJmWXF80DI=
error: Cannot build '/nix/store/qzsgncngzp9wjm215la1i94s2cj4q7ba-cargo-deps-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8z0hmfhapvcmyg8vdhyg1qhg8ylp1f9l-cargo-deps-vendor
error: Build failed due to failed dependency
error: Cannot build '/nix/store/gmhwcxykglfb14k9y20fw76cdhzyi3nn-citations-0.9.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0wmv6jhc479f79sq3z3j6xbqhn46913a-citations-0.9.0
error: Build failed due to failed dependency
```

And now we get the updated `cargoDeps` FOD hash `sha256-FCrrZ9efzTsYleOzaBVjLpC+shgwLnvHfpJmWXF80DI=`,
and can build citations 0.9.0:

```console
nixpkgs_extend_builder on  HEAD (9144c6c) [$] took 3s 
❯ nix build --no-link --print-out-paths --impure --expr '
  (import ./. { }).citations.overrideAttrs (
    finalAttrs: previousAttrs:
    {
      version = "0.9.0";
      src = previousAttrs.src.overrideAttrs {
        hash = "sha256-oWRBJvf7EimxIwdsr11vsN5605nZ4p4LQ1tzx/ZiCrg=";
      };
      cargoDeps = previousAttrs.cargoDeps.overrideAttrs (
        previousAttrs:
        {
          vendorStaging = previousAttrs.vendorStaging.overrideAttrs {
            hash = "";
          };
        }
      );
    }
  )
'
/nix/store/5rrjps74n9ymwyikqc9mmh7r585pzqsd-citations-0.9.0
```
