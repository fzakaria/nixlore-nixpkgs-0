From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.mingwW64.cairo
Date: Tue, 28 Oct 2025 18:19:30 +0000
Message-ID: <456516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456516
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

-

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'cairo-x86_64-w64-mingw32-1.18.4'
         whose name attribute is located at /nix/store/c98b4d1mkv8700gg8dflfpnj2zbwfk1z-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'mesonFlags' of derivation 'cairo-x86_64-w64-mingw32-1.18.4'
         at /nix/store/c98b4d1mkv8700gg8dflfpnj2zbwfk1z-source/pkgs/stdenv/generic/make-derivation.nix:824:11:
          823|           cmakeFlags = makeCMakeFlags attrs;
          824|           mesonFlags = makeMesonFlags attrs;
             |           ^
          825|         }

       … while calling the 'toFile' builtin
         at /nix/store/c98b4d1mkv8700gg8dflfpnj2zbwfk1z-source/pkgs/by-name/ca/cairo/package.nix:96:23:
           95|     ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
           96|       "--cross-file=${builtins.toFile "cross-file.conf" ''
             |                       ^
           97|         [properties]

       … while evaluating the second argument passed to builtins.toFile

       … caused by explicit throw
         at /nix/store/c98b4d1mkv8700gg8dflfpnj2zbwfk1z-source/pkgs/by-name/ca/cairo/package.nix:104:58:
          103|           }
          104|           .${stdenv.hostPlatform.parsed.kernel.name} or (throw "Unknown value for ipc_rmid_deferred_release")
             |                                                          ^
          105|         }

       error: Unknown value for ipc_rmid_deferred_release
```

### Additional context

`cairo` claims support for all platforms, so this should work.

### System metadata

x86_64-linux

### Notify maintainers

no maintainers
@MisileLab @pbsds @trofi were the last non-treewide contributions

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456516
