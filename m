From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pyopengl: simplify patching, respect LD_PRELOAD_PATH
Date: Thu, 14 May 2026 18:43:10 +0000
Message-ID: <520169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520169
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **python3Packages.pyopengl: migrate to finalAttrs**
- **python3Packages.pyopengl: simplify patching, respect LD_PRELOAD_PATH**

This makes pyopengl respect LD_PRELOAD_PATH, and may even work on fhs distros.

----

Initially I tried a patch like
```patch
diff --git a/OpenGL/platform/ctypesloader.py b/OpenGL/platform/ctypesloader.py
index d9ff006..35dadb9 100644
--- a/OpenGL/platform/ctypesloader.py
+++ b/OpenGL/platform/ctypesloader.py
@@ -35,7 +35,24 @@ def loadLibrary( dllType, name, mode = ctypes.RTLD_GLOBAL ):
     else:
         return _loadLibraryWindows(dllType, name, mode)

+import contextlib
+@contextlib.contextmanager
+def _with_nix_libs_suffixed():
+    GL_LD_LIBRARY_PATH = "@GL_LD_LIBRARY_PATH@"
+    prev_ld_library_path = os.environ.get("LD_LIBRARY_PATH", "")
+    if "LD_LIBRARY_PATH" in os.environ:
+        if prev_ld_library_path:
+            os.environ["LD_LIBRARY_PATH"] += f":{GL_LD_LIBRARY_PATH}"
+        else:
+            os.environ["LD_LIBRARY_PATH"] = GL_LD_LIBRARY_PATH
+        yield
+        os.environ["LD_LIBRARY_PATH"] = prev_ld_library_path
+    else:
+        os.environ["LD_LIBRARY_PATH"] = GL_LD_LIBRARY_PATH
+        yield
+        del os.environ["LD_LIBRARY_PATH"]

+ @_with_nix_libs_suffixed()
 def _loadLibraryPosix(dllType, name, mode):
     """Load a given library for posix systems
```
... only to learn that [dlopen(3) only reads `LD_LIBRARY_PATH` on program startup](https://manpages.debian.org/trixie/manpages-dev/dlopen.3.en.html).

My second approach (this PR) turned out way more simple.

----

@someoneserge: does adding the `/run/opengl-driver/lib` to the search list (for `libGL.so` and co, not `libGL_mesa.so`) actually make any sense, or should i just let libglvnd handle that?

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520169
base-commit: f2c305d87830299e751ce8edcfb2f21e0cece7cd
