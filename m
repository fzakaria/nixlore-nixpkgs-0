From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libxml2: "Resource limit exceeded: Text node too long, try XML_PARSE_HUGE"
Date: Tue, 03 Nov 2026 10:43:47 +0000
Message-ID: <582634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582634
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

LibreOffice FODT files include "text" nodes which represent images, and these can get pretty large. When using libxml2 to parse such files (via `xmllint`, `xmlstarlet`, and probably others) it crashes, suggesting to fix it by recompiling with the `XML_PARSE_HUGE` flag.

### Steps to reproduce

1. Open LibreOffice Writer
2. Include a reasonably large image
3. Save as `example.fodt`
4. Try to run something like `xmlstarlet select --text --template --value-of /office:document/office:automatic-styles/style:page-layout[1]/style:page-layout-properties/@fo:page-height example.fodt` to get the first page height.

### Minimal reproducer

```nix

```

### Expected behaviour

This should not crash.

### Screenshots

_No response_

### Relevant log output

```console
example.fodt:166471.37: Resource limit exceeded: Text node too long, try XML_PARSE_HUGE
      4IR+ZRIC3QIunIKe3fV+QR8SQt6HDO
```

### Additional context

Based on [this repository](https://github.com/martin7th/xmlstarlet-patch-huge/) it seems the original limit is 10 MB, which is quite a lot smaller than most modern computers can deal with. So it's probably safe to build libxml2 with this flag. We should probably also include the `XML_PARSE_BIG_LINES` flag, as "[t]his allows line numbers larger than 65535 to be reported correctly in error messages […]".

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58, NixOS, 26.11 (Zokor), 26.11.20261030.1c89083`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/cm5m4hjjh37s6z82rwa0vhkbcga3m8bq-source`

### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/582634
