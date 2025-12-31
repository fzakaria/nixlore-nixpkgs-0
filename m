From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: go-away
Date: Wed, 31 Dec 2025 15:16:59 +0000
Message-ID: <475628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475628
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build .#go-away.goModules -L`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/9wvysf5780x5afznwxjz4hdrc8dn5bnc-go-away-0.7.0-go-modules.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/q7fk4c7wqr9aqjprnlc7d5nj6g75zfbp-go-away-0.7.0-go-modules
       Last 25 log lines:
       >        github.com/tetratelabs/wazero@v1.9.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >        github.com/yl2chen/cidranger@v1.0.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >         golang.org/x/crypto@v0.37.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >         cel.dev/expr@v0.23.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >        github.com/antlr4-go/antlr/v4@v4.13.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >       github.com/beorn7/perks@v1.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >      github.com/cespare/xxhash/v2@v2.3.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >         github.com/itchyny/timefmt-go@v0.1.6: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >        github.com/kevinpollet/nego@v0.0.0-20211010160919-a65cd48cee43: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >      github.com/munnerz/goautoneg@v0.0.0-20191010083416-a7dc8b61c822: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >     github.com/prometheus/client_model@v0.6.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >   github.com/prometheus/common@v0.63.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >        github.com/prometheus/procfs@v0.16.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >        github.com/stoewer/go-strcase@v1.3.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >        golang.org/x/exp@v0.0.0-20250408133849-7e4ce0ab07d0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >         golang.org/x/net@v0.39.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >    golang.org/x/sys@v0.32.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >    golang.org/x/text@v0.24.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >   google.golang.org/genproto/googleapis/api@v0.0.0-20250422160041-2d3770c4ea7f: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >        google.golang.org/genproto/googleapis/rpc@v0.0.0-20250422160041-2d3770c4ea7f: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >        google.golang.org/protobuf@v1.36.6: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >
       >  To ignore the vendor directory, use -mod=readonly or -mod=mod.
       >  To sync the vendor directory, run:
       >              go mod vendor
       For full logs, run:
         nix log /nix/store/9wvysf5780x5afznwxjz4hdrc8dn5bnc-go-away-0.7.0-go-modules.drv
```

### Additional context

I haven't seen this error before. It seems like very few packages actually take this advice run [go mod vendor](https://github.com/NixOS/nixpkgs/blob/f2bd99d285e6ce39dd0abeb5698c2762247e8c67/pkgs/by-name/co/coredns/package.nix?plain=1#L81). It feels like there might be an easier solution?

### System metadata

system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.33.0, nixpkgs: not found

### Notify maintainers

@mweinelt 


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475628
