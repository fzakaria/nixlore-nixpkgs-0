From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clipcat (unnecessary parentheses around closure body)
Date: Sat, 15 Nov 2025 12:48:39 +0000
Message-ID: <461906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461906
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A clipcat`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
>    Compiling vte v0.11.1
       >    Compiling linicon-theme v1.2.0
       >    Compiling clipcat-server v0.21.1 (/build/source/crates/server)
       >    Compiling timer v0.2.0
       > error: unnecessary parentheses around closure body
       >   --> crates/server/src/snippets/mod.rs:42:33
       >    |
       > 42 |                     .map(|file| (async move { (tokio::fs::read(&file).await.ok(), file) })),
       >    |                                 ^                                                        ^
       >    |
       >    = note: requested on the command line with `-D unused-parens`
       > help: remove these parentheses
       >    |
       > 42 -                     .map(|file| (async move { (tokio::fs::read(&file).await.ok(), file) })),
       > 42 +                     .map(|file| async move { (tokio::fs::read(&file).await.ok(), file) }),
       >    |
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251113.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.3`

### Notify maintainers

@xrelkd @Bot-wxt1221 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461906
