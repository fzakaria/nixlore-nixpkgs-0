From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: add overridable global RUSTFLAGS
Date: Mon, 17 Aug 2026 17:31:24 +0000
Message-ID: <443299.c5318210824@nixpkgs.nixlore.dev>
In-Reply-To: <443299@nixpkgs.nixlore.dev>
References: <443299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443299#issuecomment-5318210824
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the same effect appears to be  achievable without this patch using NIX_RUSTFLAGS in an overlay like this:

```nix
_final: prev:
let
  inherit (prev) lib;
  isZen3Target = (prev.stdenv.hostPlatform.gcc.arch or null) == "znver3";
in
lib.optionalAttrs isZen3Target {
  rustPlatform = prev.rustPlatform.overrideScope (
    _rustFinal: rustPrev: {
      buildRustPackage = lib.extendMkDerivation {
        constructDrv = rustPrev.buildRustPackage;
        extendDrvArgs = _finalAttrs: previousAttrs: {
          env = (previousAttrs.env or { }) // {
            NIX_RUSTFLAGS = lib.concatStringsSep " " (
              builtins.filter (value: value != "") [
                (toString (previousAttrs.env.NIX_RUSTFLAGS or ""))
                "-C target-cpu=znver3"
              ]
            );
          };
        };
      };
    }
  );
}
```

Maybe this should go in docs somewhere? This snippet is llm generated and nonobvious to me... I have a vague idea why this works. Like, looking at it, I understand "oh, they kind of just added to NIX_RUSTFLAGS, and then that's applied to the derivation attributes". But I do not think I would have ever come up with this. *Maybe* I could reconstruct something like it having seen this.

 NIX_RUSTFLAGS doesn't seem to be documented, though I can kinda see what's going on by grepping for it. extendMkDerivation [is documented](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.customisation.extendMkDerivation), but I sure wouldn't have been able to write this snippet just from reading its docs.
