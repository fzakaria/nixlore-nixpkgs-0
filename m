From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/dev-environments: add starter guide for dev environments
Date: Sat, 18 Jul 2026 15:50:00 +0000
Message-ID: <543258.patch.47404376cf29@nixpkgs.nixlore.dev>
In-Reply-To: <543258@nixpkgs.nixlore.dev>
References: <543258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543258/commits/47404376cf29f7a96b613a1d159d2ef2890bf092
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/first-package.chapter.md                 | 84 --------------------
 doc/getting-started/dev-environments.md      | 49 ++++++++++++
 doc/getting-started/first-package.chapter.md | 84 ++++++++++++++++++++
 doc/getting-started/getting-started.part.md  |  6 ++
 doc/manual.md.in                             |  2 +-
 doc/redirects.json                           |  6 ++
 6 files changed, 146 insertions(+), 85 deletions(-)
 delete mode 100644 doc/first-package.chapter.md
 create mode 100644 doc/getting-started/dev-environments.md
 create mode 100644 doc/getting-started/first-package.chapter.md
 create mode 100644 doc/getting-started/getting-started.part.md

diff --git a/doc/first-package.chapter.md b/doc/first-package.chapter.md
deleted file mode 100644
index 19a8583fea79..000000000000
--- a/doc/first-package.chapter.md
+++ /dev/null
@@ -1,84 +0,0 @@
-# Package your first application {#chap-first-package}
-
-Package an application with Nixpkgs by picking the build helper for its language and setting a few attributes.
-
-Each language ecosystem has its own build helper.
-See [](#chap-language-support) for the full set.
-
-## Package a Go application {#first-package-go}
-
-`buildGoModule` builds Go programs that use Go modules.
-
-Write the package to `package.nix`:
-
-:::{.example #ex-first-package-go}
-
-# Package `pet` with `buildGoModule`
-
-```nix
-# package.nix
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-}:
-buildGoModule (finalAttrs: {
-  pname = "pet";
-  version = "0.3.4";
-
-  src = fetchFromGitHub {
-    owner = "knqyf263";
-    repo = "pet";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Gjw1dRrgM8D3G7v6WIM2+50r4HmTXvx0Xxme2fH9TlQ=";
-  };
-
-  vendorHash = "sha256-6hCgv2/8UIRHw1kCe3nLkxF23zE/7t5RDwEjSzX3pBQ=";
-
-  meta = {
-    description = "Simple command-line snippet manager, written in Go";
-    homepage = "https://github.com/knqyf263/pet";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kalbasit ];
-  };
-})
-```
-
-:::
-
-`buildGoModule` needs `pname`, `version`, `src`, and `vendorHash`.
-
-Pin Nixpkgs and call the package from `default.nix`:
-
-```nix
-# default.nix
-let
-  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
-  pkgs = import nixpkgs { };
-in
-pkgs.callPackage ./package.nix { }
-```
-
-Build it:
-
-```shell
-$ nix-build ./default.nix
-# or equivalent
-$ nix-build
-```
-
-Run it:
-
-```shell
-$ ./result/bin/pet --help
-pet - Simple command-line snippet manager.
-```
-
-`vendorHash` pins the fetched dependencies.
-To find its value:
-
-1. Set `vendorHash` to an empty string `""`.
-2. Run `nix-build`.
-3. Copy the correct value from the error into `vendorHash`.
-
-See the [Go reference](#sec-language-go) for every attribute and advanced usage.
diff --git a/doc/getting-started/dev-environments.md b/doc/getting-started/dev-environments.md
new file mode 100644
index 000000000000..4b85ed40733a
--- /dev/null
+++ b/doc/getting-started/dev-environments.md
@@ -0,0 +1,49 @@
+# Dev environments {#dev-environments}
+
+Create a `shell.nix` with the following:
+
+```nix
+# shell.nix
+let
+  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
+  pkgs = import nixpkgs { };
+in
+pkgs.mkShell {
+  packages = [ pkgs.python3 ];
+  shellHook = ''
+    echo "Welcome in my nix shell"
+  '';
+}
+```
+
+run
+
+```sh
+nix-shell
+```
+
+This activates your `shell.nix` and you should see:
+
+```sh
+unpacking 'https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz' into the Git cache...
+Welcome in your nix shell
+```
+
+python3 is available
+
+```sh
+$ python3 --version
+```
+
+To leave the shell
+
+```bash
+ctrl+D
+```
+
+:::{.note}
+You should use [pinned nixpkgs](https://nix.dev/guides/recipes/dependency-management.html).
+The example used `unstable` here for demonstration purposes only
+:::
+
+For further information check out [nix-shell](https://nix.dev/manual/nix/stable/command-ref/nix-shell)
diff --git a/doc/getting-started/first-package.chapter.md b/doc/getting-started/first-package.chapter.md
new file mode 100644
index 000000000000..19a8583fea79
--- /dev/null
+++ b/doc/getting-started/first-package.chapter.md
@@ -0,0 +1,84 @@
+# Package your first application {#chap-first-package}
+
+Package an application with Nixpkgs by picking the build helper for its language and setting a few attributes.
+
+Each language ecosystem has its own build helper.
+See [](#chap-language-support) for the full set.
+
+## Package a Go application {#first-package-go}
+
+`buildGoModule` builds Go programs that use Go modules.
+
+Write the package to `package.nix`:
+
+:::{.example #ex-first-package-go}
+
+# Package `pet` with `buildGoModule`
+
+```nix
+# package.nix
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pet";
+  version = "0.3.4";
+
+  src = fetchFromGitHub {
+    owner = "knqyf263";
+    repo = "pet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Gjw1dRrgM8D3G7v6WIM2+50r4HmTXvx0Xxme2fH9TlQ=";
+  };
+
+  vendorHash = "sha256-6hCgv2/8UIRHw1kCe3nLkxF23zE/7t5RDwEjSzX3pBQ=";
+
+  meta = {
+    description = "Simple command-line snippet manager, written in Go";
+    homepage = "https://github.com/knqyf263/pet";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kalbasit ];
+  };
+})
+```
+
+:::
+
+`buildGoModule` needs `pname`, `version`, `src`, and `vendorHash`.
+
+Pin Nixpkgs and call the package from `default.nix`:
+
+```nix
+# default.nix
+let
+  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
+  pkgs = import nixpkgs { };
+in
+pkgs.callPackage ./package.nix { }
+```
+
+Build it:
+
+```shell
+$ nix-build ./default.nix
+# or equivalent
+$ nix-build
+```
+
+Run it:
+
+```shell
+$ ./result/bin/pet --help
+pet - Simple command-line snippet manager.
+```
+
+`vendorHash` pins the fetched dependencies.
+To find its value:
+
+1. Set `vendorHash` to an empty string `""`.
+2. Run `nix-build`.
+3. Copy the correct value from the error into `vendorHash`.
+
+See the [Go reference](#sec-language-go) for every attribute and advanced usage.
diff --git a/doc/getting-started/getting-started.part.md b/doc/getting-started/getting-started.part.md
new file mode 100644
index 000000000000..4fffd1033fd0
--- /dev/null
+++ b/doc/getting-started/getting-started.part.md
@@ -0,0 +1,6 @@
+# Getting started {#getting-started}
+
+```{=include=} chapters
+first-package.chapter.md
+dev-environments.md
+```
diff --git a/doc/manual.md.in b/doc/manual.md.in
index c198b68c886d..e22d5b6773f9 100644
--- a/doc/manual.md.in
+++ b/doc/manual.md.in
@@ -3,10 +3,10 @@
 
 ```{=include=} chapters
 preface.chapter.md
-first-package.chapter.md
 ```
 
 ```{=include=} parts
+getting-started/getting-started.part.md
 using-nixpkgs.md
 lib.md
 stdenv.md
diff --git a/doc/redirects.json b/doc/redirects.json
index 19ac1ce89977..2be4573016b5 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -105,6 +105,9 @@
   "cuda-writing-tests": [
     "index.html#cuda-writing-tests"
   ],
+  "dev-environments": [
+    "index.html#dev-environments"
+  ],
   "ex-build-helpers-extendMkDerivation": [
     "index.html#ex-build-helpers-extendMkDerivation"
   ],
@@ -149,6 +152,9 @@
   "friction-graphics-wayland": [
     "index.html#friction-graphics-wayland"
   ],
+  "getting-started": [
+    "index.html#getting-started"
+  ],
   "ghc-deprecation-policy": [
     "index.html#ghc-deprecation-policy"
   ],
