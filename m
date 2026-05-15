From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs: built without Unicode 17 support
Date: Fri, 15 May 2026 14:44:06 +0000
Message-ID: <520492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520492
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `nodejs` in nixpkgs uses the default `icu` version which is currently set to `icu76` while Unicode 17 support was added in version 78. The upstream provided node binary bundles icu in version 78.2 so it already supports it.

This came up when I was trying to update `signal-desktop` to version 8.10.0 which adds support for new emojis; the build fails because "🫪" is not recognized as an emoji. Other apps assuming Unicode 17 support may also be affected by this mismatch.

I realize it's very late in the release cycle but I'd appreciate if this was fixed before branch-off/backported to 26.05 because `signal-desktop` updates must be backported due to upstream preventing old clients from using the service.

### Steps to reproduce

```terminal
$ node 
Welcome to Node.js v24.15.0.
Type ".help" for more information.
> process.versions.icu
'76.1'
```

### Expected behaviour

node uses `icu >= 78`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

node: @aduh95 
icu: @7c6f434c 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520492
