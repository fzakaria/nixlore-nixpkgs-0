From: "Testare" <Testare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: activemq+tomcat9: fails to build together in home manager (conflicting LICENSE subpaths)
Date: Wed, 17 Sep 2025 16:53:50 +0000
Message-ID: <443804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443804
X-GitHub-Login: Testare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am unable to include both packages (activemq and tomcat9) in my home manager configuration, when I do I get the error in the logs (two given paths contain a conflicting subpath: "LICENSE")

### Steps to reproduce

Add both packages into `home.packages` in home manager.
```
home.packages = with pkgs; [ activemq tomcat9 ];
```

### Expected behaviour

Both packages being installed together without issue

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/9g1zd7xvah8hj8nb0f7ckshn7pqv6hc6-home-manager-path.drv' failed with exit code 25;
       last 5 log lines:
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/iks75jxfdghzxj38w092ipp0z08d5z0j-apache-tomcat-9.0.108/LICENSE' and
       >   `/nix/store/z0f5cgnb7wjzk126f5yyg1bfkxgnzzr2-activemq-6.1.7/LICENSE'
       > hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
       > hint: `pkgs.nix-diff` can be used to compare derivations
```

### Additional context

While debugging I found [this reddit thread](https://www.reddit.com/r/NixOS/comments/1ir70er/strange_collision_of_packages/) which suggests the course of action of opening up this issue and requesting the LICENSE file being moved out of the root of these packages into a subdirectory.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/baj76wzp79rg1l7lvygym26mz95a6czz-nixpkgs/nixpkgs`

### Notify maintainers

@anthonyroussel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/443804
