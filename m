From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: solvespace
Date: Fri, 10 Oct 2025 20:54:55 +0000
Message-ID: <450793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450793
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build . -A solvespace`

Fixed using suggested change
```diff
diff --git a/pkgs/by-name/so/solvespace/package.nix b/pkgs/by-name/so/solvespace/package.nix
index 7db3f17c387f..c55d1f96c861 100644
--- a/pkgs/by-name/so/solvespace/package.nix
+++ b/pkgs/by-name/so/solvespace/package.nix
@@ -90,7 +90,13 @@ stdenv.mkDerivation rec {
     EOF
   '';

-  cmakeFlags = [ "-DENABLE_OPENMP=ON" ];
+  cmakeFlags = [
+    "-DENABLE_OPENMP=ON"
+  ]
+  ++ lib.optionals (lib.versionOlder version "11.4") [
+   # Fix the build with CMake 4.
+   "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];

   meta = {
     description = "Parametric 3d CAD program";
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308135195

### Relevant log output
```console
CMake Error at extlib/mimalloc/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
```
### Additional context

This seems to have be fixed by upstream setting an appropriate cmake version in CMakeLists.txt. However a new release including the fix is not yet available.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0, NixOS, 25.11 (Xantusia), 25.11.20251006.8913c16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/dadada/.config/nix/nix.conf:/nix/store/xsh698rv45vmf8y8mf5wl9pwx53hgkdh-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/rmdbggbsmm4jd92rkbgfpsqf1pz8pk5b-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/q31rwxq31qix2cnr7aff0ha2j66pwnpx-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/dadada/.config/kdedefaults/nix/nix.conf:/nix/store/xsh698rv45vmf8y8mf5wl9pwx53hgkdh-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/rmdbggbsmm4jd92rkbgfpsqf1pz8pk5b-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/q31rwxq31qix2cnr7aff0ha2j66pwnpx-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/dadada/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/dadada/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/dadada/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/dadada/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zxl9ivn2v7xcrzlf4j036fl6av34zwv9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/pjb949sp1v88kps52d0bkvq00phmdzsz-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450793
