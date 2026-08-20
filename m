From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.filesystem.packagesFromDirectoryRecursive: `callPackage` is required but unused when `newScope` is given
Date: Thu, 20 Aug 2026 01:57:26 +0000
Message-ID: <554562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554562
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `lib.filesystem.packagesFromDirectoryRecursive` function has the `callPackage` parameter be required, but this is misleading, since passing `newScope` will actually make it completely unused in most cases:

## Steps to reproduce
```sh
$ tree
.
├── default.nix
└── pkgs
    ├── bar
    │   └── package.nix
    └── foo
        └── package.nix

```
```nix
# default.nix
with import <nixpkgs> {};
lib.packagesFromDirectoryRecursive {
  inherit newScope;
  callPackage = throw "nope";
  directory = ./pkgs;
}
```
## Actual behavior

The above code somehow run just fine, as long as `pkgs` doesn't contain a `package.nix` file, which in most cases it doesn't (otherwise, users would probably reach for `callPackage ./pkgs/package.nix {}` instead). In reality, `lib.callPackageWith` will be used, instead of the specified `callPackage` (which makes sense, because currently the signature requires a `lib.callPackage`-like function, not a `lib.callPackageWith`-like one).

## Expected behavior

Either the `callPackage` specified is actually used, or a warning is printed if it goes unused. It also stops being a required argument, and instead just gets a normal error if it's required, just like the `newScope` argument already works.

## Additional context

It seems like somewhat of a design mistake that the parameter is `callPackage` instead of `callPackageWith`, but maybe it's an historical leftover? It looks like [a few uses of this function](https://github.com/search?q=language%3Anix+%22packagesFromDirectoryRecursive%22&type=code) already just set `callPackage` to an application of `callPackagesWith`, and it's a very easy thing to do anyway for the end-user. (Note that the previously linked code search also shows quite a few uses of `callPackage` and `newScope` being combined despite the previously shown uselessness of that!)

Ideally, the above call would be something like this instead:
```nix
packagesFromDirectoryRecursive {
  callPackageWith = ...;
  directory = ./pkgs;
}
```
and the `newScope` would be automatically created based on how `pkgs.newScope` works, but with the specified `callPackageWith`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554562
