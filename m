From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv.mkDerivation: makeDerivationExtensible: false warning when `src` not presented
Date: Mon, 17 Nov 2025 17:25:26 +0000
Message-ID: <462630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462630
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The `version`-overridden warning added by `mkDerivationExtensible` to `<pkg>.overrideAttrs` means to be triggered when the `version` attribute is overridden, but the (existing) `src` attribute is not.

However, such triggering condition doesn't include the existence of `src`. When the `version` attribute of an `src`-less derivation is overridden, the warning shows up.

## Reproducer
```nix
((pkgs.stdenv.mkDerivation {
  pname = "mypackage";
  version = "0-myversion";
}).overrideAttrs (previousAttrs: {
  version = "1-myversion";
}))
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462630
