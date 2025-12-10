From: "caangeenbrug-fvt" <caangeenbrug-fvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgs.vscode-extensions.ms-python.python
Date: Wed, 10 Dec 2025 10:52:45 +0000
Message-ID: <469557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469557
X-GitHub-Login: caangeenbrug-fvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

For 25.11, try to build vscode like this:
```nix
{ pkgs, ... }:
{
  programs.vscode = {
    enable = true;
    extensions = with pkgs.vscode-extensions; [
      ms-python.python
  };
}
```

The issue that arises is that the build keeps hanging on the Python build. It looks like this was a problem before (see https://github.com/NixOS/nixpkgs/issues/262000). But that issue is closed and I cannot reopen it.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[1/1/18 built, 1 copied (40.7/40.7 MiB), 17.2 MiB DL] building python3.13-debugpy-1.8.17 (pytestCheckPhase): ........................................................................ [ 97%]
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`



### Notify maintainers

@jraygauthier 
@jfchevrette 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469557
