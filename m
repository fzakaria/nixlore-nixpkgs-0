From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pyopengl: fix runtimeLibs, enable checks on linux
Date: Thu, 29 Oct 2026 16:50:29 +0000
Message-ID: <580590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580590
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **python3Packages.pyopengl: fix runtimeLibs**
- **python3Packages.pyopengl: enable checks on linux**

The first commit fixes a silly double `/lib`, apparent when you run `$ cat $( nix-build . -A python3Packages.pyopengl.patches )`:
```patch
diff --git a/OpenGL/platform/ctypesloader.py b/OpenGL/platform/ctypesloader.py
index d9ff006..ce7d99e 100644
--- a/OpenGL/platform/ctypesloader.py
+++ b/OpenGL/platform/ctypesloader.py
@@ -59,6 +59,12 @@ def _loadLibraryPosix(dllType, name, mode):
     ])))
     err = None

+    filenames_to_try = [
+        (f"{prefix}/{filename}" if prefix else filename)
+        for prefix in ":/run/opengl-driver/lib/lib:/nix/store/wwfxbskbriy9w5cyabx4z2sdak6n6jvs-libglvnd-1.7.0/lib:/nix/store/bia0a5iv1i780a2rh10hhab168mmil4h-glu-9.0.3/lib:/nix/store/7bp780bw3cclkk81za5qqqzhjrpw0h77-freeglut-3.8.0/lib:/nix/store/jihqnh3yjh8gx32bn9rzzblry3grpcyi-gle-3.1.2/lib".split(":")
+        for filename in filenames_to_try
+    ]
+
     for filename in filenames_to_try:
         try:
             result = dllType(filename, mode)
```
The second commit runs the test suite on linux, with a somewhat hacky x11 session.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580590
base-commit: 19b8420574dff520913fc7e3ab7a27f2d1a45f43
