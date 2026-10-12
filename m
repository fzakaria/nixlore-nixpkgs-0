From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/48] doc/python: explain withPackages splicing
Date: Mon, 12 Oct 2026 05:03:47 +0000
Message-ID: <573073.patch.fa2f51f3f72c@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/fa2f51f3f72c105d698bac40066c8ca59cf256cb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 4a8db80289fa..7bbf4a160599 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -615,6 +615,22 @@ python3.withPackages (ps: [ ps.pyramid ])
 
 Now, `ps` is set to `python3Packages`, matching the version of the interpreter.
 
+When cross-compiling, environments created by `withPackages` support
+[dependency splicing](#ssec-cross-dependency-implementation). For example, in a derivation:
+
+```nix
+{
+  nativeBuildInputs = [
+    (python3.withPackages (ps: [ ps.cffi ]))
+  ];
+}
+```
+
+This selects Python and `cffi` for the build platform. In `buildInputs`, the same
+expression selects them for the host platform. Select packages from the callback's
+`ps` argument so they match the selected interpreter; packages captured from
+outside the callback are not automatically replaced with their platform variants.
+
 As [`python.withPackages`](#python.withpackages-function) uses [`python.buildEnv`](#python.buildenv-function) under the hood, it also
 supports the `env` attribute. The `shell.nix` file from the previous section can
 thus be also written like this:
