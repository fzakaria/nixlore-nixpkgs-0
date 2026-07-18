From: "Niels Vanden Bussche" <146708730+njvdnbus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: add documentation for writers
Date: Sat, 18 Jul 2026 09:46:47 +0000
Message-ID: <543177.patch.c33268550e00@nixpkgs.nixlore.dev>
In-Reply-To: <543177@nixpkgs.nixlore.dev>
References: <543177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543177/commits/c33268550e00395446f0e4f015e838e3dd2f9d9e
X-GitHub-Login: njvdnbus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a "Writers" chapter to the Nixpkgs manual documenting the
`pkgs.writers` Python helpers, wire it into the build-helpers manual,
register its anchors, and add a release note.

Closes #89759.

fix typo
---
 doc/build-helpers.md                 |  1 +
 doc/build-helpers/writers.chapter.md | 46 ++++++++++++++++++++++++++++
 doc/redirects.json                   |  9 ++++++
 doc/release-notes/rl-2611.section.md |  2 ++
 4 files changed, 58 insertions(+)
 create mode 100644 doc/build-helpers/writers.chapter.md

diff --git a/doc/build-helpers.md b/doc/build-helpers.md
index 8b38a79ceff4..c699ba6a3a5e 100644
--- a/doc/build-helpers.md
+++ b/doc/build-helpers.md
@@ -20,6 +20,7 @@ There is no uniform interface for build helpers.
 build-helpers/fixed-point-arguments.chapter.md
 build-helpers/fetchers.chapter.md
 build-helpers/trivial-build-helpers.chapter.md
+build-helpers/writers.chapter.md
 build-helpers/testers.chapter.md
 build-helpers/dev-shell-tools.chapter.md
 build-helpers/special.md
diff --git a/doc/build-helpers/writers.chapter.md b/doc/build-helpers/writers.chapter.md
new file mode 100644
index 000000000000..ee1e79f5c311
--- /dev/null
+++ b/doc/build-helpers/writers.chapter.md
@@ -0,0 +1,46 @@
+# Writers {#chap-writers}
+
+The `pkgs.writers` helpers let you write a small Python script directly inside a Nix expression. You provide a script as text, and it builds a ready to run program for you.
+
+They do two useful things:
+
+- If your script needs a library, the writer makes it available, so you don't have to install anything or use `nix-shell`.
+- Before finishing, the writer checks your script with `flake8`. If something is wrong, the build fails, so a broken script never gets built.
+
+They are meant for short scripts. For real programs made of many files, use [`buildPythonApplication`](#buildpythonapplication-function) instead.
+
+## Python writers {#ssec-writers-python}
+
+There are two writers, and each has a `Bin` version:
+
+- `writePython3` gives you the script itself. `writePyPy3` is the same but uses PyPy.
+- `writePython3Bin` gives you a small package with the program in a `bin/` folder, ready to add to `PATH`.
+
+Each one takes a name, a set of options, and the script. The options are:
+
+`libraries` (default: none)
+:   The packages your script needs to import, like `[ pkgs.python3Packages.pyyaml ]`.
+
+`flakeIgnore` (default: none)
+:   [`flake8` warnings](https://flake8.pycqa.org/en/latest/user/error-codes.html) to ignore, like `[ "E501" ]` for long lines.
+
+`doCheck` (default: `true`)
+:   Set to `false` to turn off the `flake8` check.
+
+:::{.example #ex-writers-writePython3Bin}
+# A Python 3 program that uses a library
+
+```nix
+writePython3Bin "whatsmyip"
+  {
+    libraries = [ pkgs.python3Packages.requests ];
+  }
+  ''
+    import requests
+
+    resp = requests.get("https://api.ipify.org?format=json", timeout=10)
+    print("your public IP is:", resp.json()["ip"])
+  ''
+```
+
+This builds `bin/whatsmyip`. The script can `import requests` because the writer set Python up with that library. You would run this using: `nix-build writers-test.nix`
diff --git a/doc/redirects.json b/doc/redirects.json
index 183986feb1d9..30d633bfc399 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -11,6 +11,9 @@
   "chap-toolchains": [
     "index.html#chap-toolchains"
   ],
+  "chap-writers": [
+    "index.html#chap-writers"
+  ],
   "cmake-ctest": [
     "index.html#cmake-ctest"
   ],
@@ -140,6 +143,9 @@
   "ex-writeShellApplication": [
     "index.html#ex-writeShellApplication"
   ],
+  "ex-writers-writePython3Bin": [
+    "index.html#ex-writers-writePython3Bin"
+  ],
   "first-package-go": [
     "index.html#first-package-go"
   ],
@@ -917,6 +923,9 @@
   "footnote-stdenv-find-inputs-location.__back.0": [
     "index.html#footnote-stdenv-find-inputs-location.__back.0"
   ],
+  "ssec-writers-python": [
+    "index.html#ssec-writers-python"
+  ],
   "sssec-testing-octave-packages": [
     "index.html#sssec-testing-octave-packages"
   ],
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 9470fc019244..0451ee93513d 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -140,6 +140,8 @@
   They were missing before because Ceph omitted logs when this directory was missing.
   Ceph logs can grow large, so you may want to configure rotation of these logs.
 
+- The `pkgs.writers` build helpers are now documented in the [Writers](#chap-writers) chapter of the Nixpkgs manual.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
