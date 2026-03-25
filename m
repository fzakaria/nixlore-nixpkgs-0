From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache.links: pass through hardening-related flags
Date: Wed, 25 Mar 2026 20:05:12 +0000
Message-ID: <503139.c4129431365@nixpkgs.nixlore.dev>
In-Reply-To: <503139@nixpkgs.nixlore.dev>
References: <503139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503139#issuecomment-4129431365
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a small flake that reproduces the issue:

```nix
{
  inputs = {
    nixpkgs.url    = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-pr.url = "github:NixOS/nixpkgs/pull/503139/head";
  };

  outputs = { self, nixpkgs, nixpkgs-pr }:
    let
      system = "x86_64-linux";

      # brokenStdenv wraps the riscv64 cross-compiler with ccache and then
      # enables the "shadowstack" hardening flag, which maps to
      # -fcf-protection=return (x86 only).
      mkRepro = pkgs:
        let
          crossPkgs    = pkgs.pkgsCross.riscv64;
          crossCC      = crossPkgs.stdenv.cc;
          ccacheCC     = pkgs.ccacheWrapper.override { cc = crossCC; };
          brokenStdenv = crossPkgs.stdenv.override { cc = ccacheCC; };
        in
        brokenStdenv.mkDerivation {
          name = "repro";
          hardeningEnable = [ "shadowstack" ];
          src = pkgs.writeText "hello.c" ''
            int main(void) { return 0; }
          '';
          unpackPhase  = "cp $src hello.c";
          buildPhase   = "$CC -o hello hello.c";
          installPhase = "mkdir -p $out/bin && mv hello $out/bin/";
        };
    in
    {
      packages.${system} = {
        # Fails: cc1: error: '-fcf-protection' is not compatible with this target
        without-fix = mkRepro nixpkgs.legacyPackages.${system};

        # Succeeds: hardeningUnsupportedFlags is propagated, hardening is suppressed
        with-fix    = mkRepro nixpkgs-pr.legacyPackages.${system};

        default = self.packages.${system}.without-fix;
      };
    };
}
```

A slightly convoluted example, but the case in which I encountered it (Intels LLVM fork) requires multi-hour long builds ^^'
