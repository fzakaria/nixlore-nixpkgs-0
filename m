From: "Hi-Timofey" <Hi-Timofey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shuffledns: runtime dependency not present
Date: Thu, 19 Feb 2026 17:48:52 +0000
Message-ID: <492190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492190
X-GitHub-Login: Hi-Timofey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

ShuffleDNS is essentially a wrapper for MassDNS, which uses the MassDNS binary under the hood, but the package itself is not included in the ShuffleDNS dependency.

### Steps to reproduce

1. `echo '1.1.1.1' > /tmp/resolver.txt`
2. `nix-shell -p shuffledns`
3. `echo example.com | shuffledns -d example.com -mode resolve -r /tmp/resolver.txt`
4. Got **[FTL] Could not create runner: could not find massdns binary**
5. Exit shell
6. `nix-shell -p shuffledns massdns`
7. `echo example.com | shuffledns -d example.com -mode resolve -r /tmp/resolver.txt` (same as step 3)
8. Everything's fine

### Expected behaviour

massdns must be a runtime dependency for this package

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7-zen1, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@michaelBelsanti 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/492190
