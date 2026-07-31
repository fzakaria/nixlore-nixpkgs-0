From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: files duplicated between `node_modules` and `node_modules.asar.unpacked`
Date: Fri, 31 Jul 2026 18:07:47 +0000
Message-ID: <547856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547856
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When updating to the latest `nixos-unstable` release, I noticed that VS Code required a few hundred MB of additional storage.

While looking through the build output, I found what appears to be an existing issue in the nixpkgs packaging: the Linux builder extracts `resources/app/node_modules.asar` into `resources/app/node_modules`, while also retaining `resources/app/node_modules.asar.unpacked`.

The files from `node_modules.asar.unpacked` are already included in the extracted `node_modules tree`. As a result, ~280 MB of files are stored twice in the final package.

### Steps to reproduce

Build VS Code and compare the contents of the two directories
```sh
out=$(nix build nixpkgs#vscode --no-link --print-out-paths)
left="$out/lib/vscode/resources/app/node_modules"
right="$out/lib/vscode/resources/app/node_modules.asar.unpacked"
```

### Expected behaviour

The unpacked files should only be stored once.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Probably introduced back in 2021 by #137912

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.11 (Zokor), 26.11.20260730.1559d3d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source`

### Notify maintainers

@eadwu @bobby285271 @johnrtitor @JeffLabonte @wetrustinprize @oenu @yuannan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/547856
