From: "johannes1197" <johannes1197@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evcc: Eebus with elli wallbox does not work
Date: Sun, 21 Jun 2026 14:12:07 +0000
Message-ID: <533927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533927
X-GitHub-Login: johannes1197
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

There is a bug in the elli series 1 certificates and because of it golang does not accept the certificate.
See here for more details: https://github.com/evcc-io/eebus/issues/1#issuecomment-1147282171

Evcc does apply a patch to the go library. It can be found here:
https://github.com/evcc-io/evcc/blob/master/packaging/patch/asn1.diff

This patch also needs to be applied to the nix package. Unfortunately the only way I found is to apply this patch directly to the golang package
```
goPatched = go_1_26.overrideAttrs (old: {
    patches = old.patches ++ [./asn1.diff];
  });
```

### Steps to reproduce

- Elli Charger Generation 1 needed
- Try to add it to evcc this does not work

### Expected behaviour

I can connect a elli charger generation 1 with evcc

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11.11994.e820eb4a444b"`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533927
