From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/eval: Allow disallowed attrs to depend on other disallowed attrs
Date: Tue, 30 Jun 2026 12:57:05 +0000
Message-ID: <537051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537051
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow up to #533376 and will be necessary for #531180 

## Motivation

With a dependency chain like

    a -> b -> c

it was not possible to e.g. add a `meta.problems.removal` to b, because that would cause b to be entirely unavailable as a dependency.

This PR slightly lifts that restriction by allowing both a and b to be marked with such a problem without causing a CI failure.

This is useful for:
- Having a problem on a package that needs to be removed but still has dependents (which then also need a problem)
- Having a problem on a package that is aliased under another attribute, which counts as a dependency

## Things done
- [x] Tested that packages with internally disallowed `meta.problems` kinds are still allowed by CI for packages without dependents:
  - Add `problems.removal.message = "Removed"` to `CuboCore.coregarage`
  - Run `nix-build ci -A eval.singleSystem --arg quickTest true`, it should succeed
- [x] Tested that such packages are still evaluated:
  - (continued from steps above)
  - Break coregarage's evaluation by changing `qt6.qtbase` to `qt6.qbase`
  - Run `nix-build ci -A eval.singleSystem --arg quickTest true`, it should fail with an error indicating the problem:
    ```
    error: attribute 'qbase' missing
       at /nix/store/jninim9a6czcn64dd41plax34g017sd2-source/pkgs/applications/misc/cubocore-packages/coregarage/default.nix:32:5:
           31|   buildInputs = [
           32|     qt6.qbase
             |     ^
           33|     libarchive
       Did you mean one of qtbase or qmake?
    ```
- [x] Tested that such packages still can't be used as dependencies of allowed packages:
  - (continued from steps above)
  - Fix evaluation of coregarage again
  - Add this to `all-packages.nix`:
    ```nix
    AAAtestPackage = pkgs.buildEnv {
      name = "testPackage";
      paths = [ CuboCore.coregarage ];
      meta.description = "Test package";
    };
    ```
  - Run `nix-build ci -A eval.singleSystem --arg quickTest true`, it should fail with an error indicating that coregarage is used internally:
    ```
    error: evaluation aborted with the following error message: 'CuboCore.coregarage is disallowed from being used within Nixpkgs, because it has certain meta.problems whose kinds are disallowed: {
      removal = {
        kind = "removal";
        message = "Removal";
      };
    }'
    ```
- [x] Tested that disallowed packages can now depend on disallowed packages:
  - (continued from steps above)
  - Add the following to `AAAtestPackage`:
    ```
    meta.problems.removal.message = "Depends on CuboCore.coregarage";
    ```
  - Run `nix-build ci -A eval.singleSystem --arg quickTest true`, it should succeed (**this failed before**)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537051
base-commit: cfacbdd4c3d4c74bf5c95ee5e7ea0b23bec97803
