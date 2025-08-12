From: "elkcl" <elkcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313: `.doc` isn't part of the hydra jobset and isn't being built in the nixos-25.05 cache
Date: Tue, 12 Aug 2025 16:01:36 +0000
Message-ID: <433129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433129
X-GitHub-Login: elkcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

On nixos-25.05 (commit `85dbfc7`) `pkgs.python313.doc` does not exist in the [binary cache](https://cache.nixos.org) and is being built from source (outPath is `/nix/store/m187jc20n5gv5n1f6d30vicgqdma0vx1-python3.13-3.13.4-doc`).

There is no such problem on nixos-unstable (commit `ddae11e`): outPath `/nix/store/la0g1m0fajkhwjh19k2whm9gbzsqdi6y-python3.13-3.13.5-doc` is present in the cache.

### Steps to reproduce

```
$ nix repl
Nix 2.23.1
Type :? for help.
nix-repl> pkgs-stable = import (fetchTarball {url = "https://releases.nixos.org/nixos/25.05/nixos-25.05.808080.ddae11e58c0c/nixexprs.tar.xz"; sha256 = "0qrb2hgkgfra1ljcbkdg7v0vnszy6ibnidari30fzih31qkk6fnh";}) {}

nix-repl> pkgs-stable.python313.doc.outPath
"/nix/store/m187jc20n5gv5n1f6d30vicgqdma0vx1-python3.13-3.13.4-doc"

nix-repl> pkgs-unstable = import (fetchTarball { url = "https://releases.nixos.org/nixos/unstable/nixos-25.11pre841808.85dbfc7aaf52/nixexprs.tar.xz"; sha256 = "0bqpz7xsyv8iymc8i0s5arj1bswq831xhjn9zds4ynv4kscacqi4"; }) {}

nix-repl> pkgs-unstable.python313.doc.outPath                                     
"/nix/store/la0g1m0fajkhwjh19k2whm9gbzsqdi6y-python3.13-3.13.5-doc"
```

```
$ nix path-info /nix/store/m187jc20n5gv5n1f6d30vicgqdma0vx1-python3.13-3.13.4-doc --store https://cache.nixos.org
don't know how to build these paths:
  /nix/store/m187jc20n5gv5n1f6d30vicgqdma0vx1-python3.13-3.13.4-doc
error: path '/nix/store/m187jc20n5gv5n1f6d30vicgqdma0vx1-python3.13-3.13.4-doc' is not valid
```

```
$ curl https://cache.nixos.org/m187jc20n5gv5n1f6d30vicgqdma0vx1.narinfo
404
```


```
$ nix path-info /nix/store/la0g1m0fajkhwjh19k2whm9gbzsqdi6y-python3.13-3.13.5-doc --store https://cache.nixos.org
/nix/store/la0g1m0fajkhwjh19k2whm9gbzsqdi6y-python3.13-3.13.5-doc
```

```
$ curl https://cache.nixos.org/la0g1m0fajkhwjh19k2whm9gbzsqdi6y.narinfo
StorePath: /nix/store/la0g1m0fajkhwjh19k2whm9gbzsqdi6y-python3.13-3.13.5-doc
URL: nar/04bvbvpl5isij6r94s2crgvldkfl9df483ks82hxmwqz5z9lgr1a.nar.xz
Compression: xz
FileHash: sha256:04bvbvpl5isij6r94s2crgvldkfl9df483ks82hxmwqz5z9lgr1a
FileSize: 6430500
NarHash: sha256:0q60vyyxrnkcp5n2m9wg2vx18qznn00cfws2i6mgmlppm1j19vka
NarSize: 53817416
References: 
Deriver: jc8l1lps1fmshl6np71z2g4zgadycid6-python3.13-3.13.5-doc.drv
Sig: cache.nixos.org-1:F7CP3yuYBtZtWVTBHtd9vq7WPIWuhimA4KYDVuf0Dan49+OjK1tYfZa1t8oVAuSNX5Q2XpQ4B4QXXokZC1vlDw==
```

### Expected behaviour

docs on both releases should be cached

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.9-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@mweinelt @natsukium

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433129
