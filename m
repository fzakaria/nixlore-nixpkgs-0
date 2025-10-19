From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fb-re2: drop
Date: Sun, 19 Oct 2025 21:05:16 +0000
Message-ID: <453259.r3354671681@nixpkgs.nixlore.dev>
In-Reply-To: <453259@nixpkgs.nixlore.dev>
References: <453259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453259#pullrequestreview-3354671681
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff looks good.
- `mercurial` build tested on x86_64-linux NixOS with the following rebuild-efficient Nix expression
  ```nix
  let
    pkgsBase = (builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable").legacyPackages.${builtins.currentSystem};
    pkgsTest = (builtins.getFlake "github:NixOS/nixpkgs/refs/pull/453259/head").legacyPackages.${builtins.currentSystem};
  in
  # Rebuild-efficient `pkgs.mercurial`
  pkgsBase.callPackage pkgsTest.mercurial.override {
    python3Packages = (pkgsBase.python3.override {
      packageOverrides = final: previous: {
        google-re2 = final.callPackage pkgsTest.python3Packages.google-re2.override { };
      };
    }).pkgs;
  }
  ```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
