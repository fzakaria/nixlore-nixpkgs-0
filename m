From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evcxr: fails at runtime with "error renaming libctx.dylib" on Darwin
Date: Sat, 13 Dec 2025 16:12:41 +0000
Message-ID: <470474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470474
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

evcxr works on nixos but fails at runtime on darwin with an error about renaming `libctx.dylib`.

### Steps to reproduce

nixos:
```console
$ nix run nixpkgs#evcxr <<<'println!("{}", String::from("foo") + "bar");'
Welcome to evcxr. For help, type :help
foobar
```
darwin:
```console
$ nix run nixpkgs#evcxr <<<'println!("{}", String::from("foo") + "bar");'
Welcome to evcxr. For help, type :help
Error: Error renaming '"/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/.tmpDejfVM/target/aarch64-apple-darwin/debug/deps/libctx.dylib"' to '"/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/.tmpDejfVM/target/aarch64-apple-darwin/debug/deps/libcode_1.dylib"': No such file or directory (os error 2)
```
### Expected behaviour

should run on both platforms

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@protoben
@ma27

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470474
