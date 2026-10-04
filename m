From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: fix finalAttrs compatibility
Date: Sun, 04 Oct 2026 18:34:58 +0000
Message-ID: <519440.c5983117154@nixpkgs.nixlore.dev>
In-Reply-To: <519440@nixpkgs.nixlore.dev>
References: <519440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519440#issuecomment-5983117154
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make the result derivation overridable, we gotta decide which attributes are overridable, and make other attributes reference them.

Update:

For example,  if we with to override `passthru.unresholved`, we'll  need to reference it elsewhere as `finalAttrs.passthru.unresholved`.

```nix
{
  transformDrv =
    unresholved:
    stdenv.mkDerivation (finalAttrs: {
      src = finalAttrs.passthru.unresholved;
      # ...
      passthru = {
        inherit unresholved;
        origSrc = unresholved.src;
      };
    });
}
```

If we additionally want `passthru.origSrc` overridable, we'll need
```nix
{
  transformDrv =
    unresholved:
    stdenv.mkDerivation (finalAttrs: {
      src = finalAttrs.passthru.unresholved;
      # ...
      passthru = {
        unresholved = unresholved.overrideAttrs {
          src = finalAttrs.passthru.origSrc;
        };
        origSrc = unresholved.src;
      };
    });
}
```
