From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupatch: questionable `ed` dependency
Date: Sun, 15 Nov 2026 13:15:29 +0000
Message-ID: <588597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588597
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Removing `ed` from `nativeCheckInputs` (or disabling `doCheck`) causes the package output to change. `strings /nix/store/jjx4z5lamb00psmiyag0fqmc8gy2i640-patch-2.8.1/bin/patch | grep ed` finds `/nix/store/j2dpvp2m7zyhghnpwfrqj58fawsz8c6p-ed-1.22.6/bin/ed` in the patch binary. For what is supposedly a check input, this seems wrong.

### Steps to reproduce

remove `ed` from `nativeCheckInputs` on patch

### Minimal reproducer

```nix
diff --git a/pkgs/by-name/gn/gnupatch/package.nix b/pkgs/by-name/gn/gnupatch/package.nix
index b52a9cedee7e..49049880b5c2 100644
--- a/pkgs/by-name/gn/gnupatch/package.nix
+++ b/pkgs/by-name/gn/gnupatch/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  ed,
   autoreconfHook,
 }:
 
@@ -34,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = stdenv.hostPlatform.libc != "musl";
-  nativeCheckInputs = [ ed ];
 
   strictDeps = true;
```

### Expected behaviour

patch should not depend on its check inputs. Consequently, ed should either be listed as "real" inputs, or be removed entirely. Removing it makes the `ed-style` check skip, i am not quite sure what else may happen.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Found when casually poking https://github.com/NixOS/nixpkgs/pull/588399

### System metadata

N.A.

nixpkgs rev was 5efc7249ada6fc8df0f4bcc56bfcfafa2f7fbd42

### Notify maintainers

@mdaniels5757 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588597
