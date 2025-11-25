From: "carschandler" <carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: awscli2
Date: Tue, 25 Nov 2025 00:23:00 +0000
Message-ID: <464752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464752
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix shell nixpkgs/nixos-unstable#awscli2`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314152070

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/0pr50i4h6lzb6zswxxvjhgdckrp9gz9n-source.drv':
         specified: sha256-kxoWLjsn/JDIbxtIux+yxSjCdhR15XycBt4TMRx7VO0=
            got:    sha256-ggCy7xTvOkjy6DgsO/rPNtQiAQ4FjsK4ShrvkIHioNQ=
```

### Additional context

While the build failure isn't in this package itself, it's in the derivation that this package is built from as it has a bad source hash on the prompt-toolkit package override.

The version has already been bumped on the master branch at this point and the hash has changed there, but it still doesn't match the `got` hash--

Ah. I see now. You were inheriting `version` but the source derivation used `tag` so the hash never changed. Feel free to close once you confirm this was the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251122.050e09e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`

### Notify maintainers

@bhipple
@davegallant
@bryanasdev000
@devusb
@anthonyroussel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464752
