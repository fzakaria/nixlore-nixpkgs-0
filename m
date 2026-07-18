From: "Niels Vanden Bussche" <146708730+njvdnbus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: make documentation for writers language independent
Date: Sat, 18 Jul 2026 09:46:48 +0000
Message-ID: <543177.patch.d6f4fb2ea678@nixpkgs.nixlore.dev>
In-Reply-To: <543177@nixpkgs.nixlore.dev>
References: <543177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543177/commits/d6f4fb2ea678975d7d40c36e799604daed0599e2
X-GitHub-Login: njvdnbus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/writers.chapter.md | 16 ++++++++++++++--
 doc/redirects.json                   |  3 +++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/writers.chapter.md b/doc/build-helpers/writers.chapter.md
index ee1e79f5c311..ba2dca343707 100644
--- a/doc/build-helpers/writers.chapter.md
+++ b/doc/build-helpers/writers.chapter.md
@@ -1,11 +1,11 @@
 # Writers {#chap-writers}
 
-The `pkgs.writers` helpers let you write a small Python script directly inside a Nix expression. You provide a script as text, and it builds a ready to run program for you.
+The `pkgs.writers` helpers let you write a small script directly inside a Nix expression. You provide a script as text, and it builds a ready to run program for you.
 
 They do two useful things:
 
 - If your script needs a library, the writer makes it available, so you don't have to install anything or use `nix-shell`.
-- Before finishing, the writer checks your script with `flake8`. If something is wrong, the build fails, so a broken script never gets built.
+- Before finishing, the writer checks your script. For Python that check is `flake8`; other languages use their own compiler or linter. If something is wrong, the build fails, so a broken script never gets built.
 
 They are meant for short scripts. For real programs made of many files, use [`buildPythonApplication`](#buildpythonapplication-function) instead.
 
@@ -44,3 +44,15 @@ writePython3Bin "whatsmyip"
 ```
 
 This builds `bin/whatsmyip`. The script can `import requests` because the writer set Python up with that library. You would run this using: `nix-build writers-test.nix`
+:::
+
+## Other writers {#ssec-writers-other}
+
+Python is not the only language with a writer. They all work the same way: give a name, sometimes a set of options, and the script. Each writer also has a `Bin` version that puts the program in a `bin/` folder.
+
+- Shells: `writeBash`, `writeDash`, `writeFish`, `writeNu`. These need no options, just a name and the script.
+- Other languages: `writeBabashka`, `writeFSharp`, `writeGuile`, `writeHaskell`, `writeJS`, `writeLua`, `writeNim`, `writePerl`, `writeRuby`, `writeRust`. Like Python, these take a `libraries` option for the packages your script imports.
+
+There are also writers for data files, which turn a Nix value into a config file: `writeJSON`, `writeTOML`, and `writeYAML`.
+
+For a working example of every writer, see the test file at [`pkgs/build-support/writers/test.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/writers/test.nix). You can build the tests yourself by running `nix-build . -A tests.writers` from the root of Nixpkgs.
diff --git a/doc/redirects.json b/doc/redirects.json
index 30d633bfc399..4e988c03e628 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -926,6 +926,9 @@
   "ssec-writers-python": [
     "index.html#ssec-writers-python"
   ],
+  "ssec-writers-other": [
+    "index.html#ssec-writers-other"
+  ],
   "sssec-testing-octave-packages": [
     "index.html#sssec-testing-octave-packages"
   ],
