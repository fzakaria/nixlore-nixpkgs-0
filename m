From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minizinc: can't load highs
Date: Tue, 22 Sep 2026 11:38:52 +0000
Message-ID: <565821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565821
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to load the HiGHS solver in minizinc, we get an error:
```
Error: plugin loading error: Failed to load plugin. Tried /nix/store/b2akn1c6jjl5y4s43cd1rsn7wfjjm4ds-minizinc-2.9.7/bin/../lib/libhighs.so, libhighs
```

### Steps to reproduce

Create a file `/tmp/min.mzn` with:
```
var 1..3: x;
var 1..3: y;
constraint x + y > 2;
solve satisfy;
```
and run:
```
❯ minizinc --solver "HiGHS" /tmp/min.mzn
Error: plugin loading error: Failed to load plugin. Tried /nix/store/b2akn1c6jjl5y4s43cd1rsn7wfjjm4ds-minizinc-2.9.7/bin/../lib/libhighs.so, libhighs
```

### Expected behaviour

No error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260714.8eeec93`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/w7jlm6h1q7x5x108zd17b9g5y157c72q-source`




### Notify maintainers

@vbgl 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565821
