From: "mattiascockburn" <mattiascockburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go 1.25: Build of software fails with linking issues on macOS 15.6
Date: Thu, 14 Aug 2025 14:19:56 +0000
Message-ID: <433688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433688
X-GitHub-Login: mattiascockburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When spawning a development environment with a recent commit of nixpkgs unstable i fail to build software on macOS. The linker will bail with the following error message:

```
/Users/cockburn_cha/go/pkg/mod/golang.org/toolchain@v0.0.1-go1.25.0.darwin-arm64/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
/nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7/bin/clang -arch arm64 -Wl,-headerpad,1144 -Wl,-flat_namespace -Wl,-bind_at_load -o $WORK/b001/exe/a.out -Qunused-arguments /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/go.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000000.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000001.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000002.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000003.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000004.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000005.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000006.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000007.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000008.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000009.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000010.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000011.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000012.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000013.o /var/folders/t_/yzst8bdd2vn7rzmc3ygk_56c0000gn/T/nix-shell.8caewK/go-link-2004010440/000014.o -lresolv -framework CoreFoundation -framework Security -O2 -g -O2 -g -O2 -g -framework CoreFoundation
Undefined symbols for architecture arm64:
  "_SecTrustCopyCertificateChain", referenced from:
      _crypto/x509/internal/macos.x509_SecTrustCopyCertificateChain_trampoline.abi0 in go.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```

Targetting an earlier release through e.g. `go.mod` (like go1.24.6), while still using go 1.25 from nix works fine. With a recent go release straight from brew the software builds fine.

The flake used to stand up the environment:
```
{
  description = "Development dependencies";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/25.05";
    nixpkgs_unstable.url = "github:NixOS/nixpkgs/5e294e6603c8a0ddd3c709d0d9ea6a688400677e";
    utils.url = "github:numtide/flake-utils";
    flake-compat = {
      url = "github:edolstra/flake-compat";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, flake-compat, utils, nixpkgs_unstable }: # unused binding is a lie!
    utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
        pkg-unstable = import nixpkgs_unstable {
          inherit system;
        };
      in
      {
        devShells.default = with pkgs; mkShell {
          nativeBuildInputs = [
            # infra / tools
            bash
            curl
            dive
            git
            git-secret
            crane
            pkg-unstable.cosign
            gnupg
            k9s
            kubernetes-helm
            mage
            skopeo
            pkg-unstable.clang
            pkg-unstable.go
            pkg-unstable.go-tools
            pkg-unstable.ginkgo
            golangci-lint
            kubectl
            kubectl-ktop
            kubectl-tree
            kubelogin-oidc
            kubectx
            pkg-unstable.stackit-cli
            stern
            talosctl
            krew
            vcluster
            pkg-unstable.opentofu
          ];
        };
      }
    );
}
```

### Steps to reproduce

Activate development environment with the flake defined above. Build software that relies on crypto/x509/internal/macos/*

### Expected behaviour

Software builds without linker errors

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/m911cjxzcmnfh890gjgz64jc968k1r7c-nixpkgs/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433688
