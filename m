From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tesseract: missing languages attr
Date: Sun, 07 Sep 2025 11:57:59 +0000
Message-ID: <440907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440907
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

On d0fc30899600b9b3466ddb260fd83deb486c32f1, `tesseract.languages` exists, and is somehow missing on 8eb28adfa3dc4de28e792e3bf49fcf9007ca8ac9

~~I didn't find any search results when looking for "tesseract languages" for which PR caused this.~~ 

Bisected to:
* #423615

### Steps to reproduce

### Expected behaviour

### Screenshots

### Relevant log output

```
$ nix eval github:nixos/nixpkgs/nixos-unstable#tesseract.languages --json | jq
error: flake 'github:nixos/nixpkgs/nixos-unstable' does not provide attribute 'packages.x86_64-linux.tesseract.languages', 'legacyPackages.x86_64-linux.tesseract.languages' or 'tesseract.languages'

$ nix eval github:nixos/nixpkgs/d0fc30899600b9b3466ddb260fd83deb486c32f1#tesseract.languages --json | jq
{
  "afr": "/nix/store/4sbqchipwp3schimn6yylg1pgcmdj7k1-afr.traineddata",
  "all": "/nix/store/1jncnixlflajcb85daq66kggsy2hb78f-all",
  "amh": "/nix/store/xfjypq3847zd55dbn0bvqv6xs1fkmwj7-amh.traineddata",
  "ara": "/nix/store/hpn2i9cbngyx7p6nk295kw26g9pmcniw-ara.traineddata",
  "asm": "/nix/store/zq370vfn8lacf9hq8d7njv8a4g0c7zkb-asm.traineddata",
  "aze": "/nix/store/v65536npg5km24v6blsxkaym2yxbx4h8-aze.traineddata",
  "aze_cyrl": "/nix/store/1kwd77fm051qbrm7s450nvkm7kas45qr-aze_cyrl.traineddata",
  "bel": "/nix/store/smid7pxcbs9smm7ya4wac2z5krxmcdjj-bel.traineddata",
  "ben": "/nix/store/mc63nrslmbwmr99v0rxaxvg8b8yikwzk-ben.traineddata",
  "bod": "/nix/store/x279v6lx79k869hksm447xlk5nhz3nwh-bod.traineddata",
  "bos": "/nix/store/fv5afayr842cq339yjhgcxmfzfvrhi68-bos.traineddata",
...
```

### Additional context

### System metadata

### Notify maintainers

@PatrickDaG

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440907
