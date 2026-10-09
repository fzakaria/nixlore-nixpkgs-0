From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] chickenPackages.chicken: enable parallel building, structured attrs and multiple outputs
Date: Fri, 09 Oct 2026 04:39:22 +0000
Message-ID: <571984.patch.43f775b24128@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984/commits/43f775b2412849275ca7811610e5e9a3cf8d8536
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parallel installation remains disabled though, since it does not work in
all scenarios.

Splitting out the documentation saves space in a deployment of chicken,
since we no longer need docs on the machine.
---
 doc/languages-frameworks/chicken.section.md     |  7 +++++++
 .../compilers/chicken/common/chicken.nix        | 17 +++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
index f93b2b0199e0..e284b0c586e5 100644
--- a/doc/languages-frameworks/chicken.section.md
+++ b/doc/languages-frameworks/chicken.section.md
@@ -48,6 +48,13 @@ might write:
 Both `chicken` and its eggs have a setup hook which configures the environment
 variables `CHICKEN_INCLUDE_PATH` and `CHICKEN_REPOSITORY_PATH`.
 
+What compiled programs use at run time is kept apart from what is only used to
+build them, so that they can be deployed without the rest:
+
+* `chicken` puts `libchicken` and the repository of its core modules in its
+  `lib` output, which is all that programs refer to. Its tools and headers,
+  which refer to the C compiler, are in `out`.
+
 ## Updating Eggs {#sec-chicken-updating-eggs}
 
 For CHICKEN 5 and 6, the egg set is generated from upstream's list of latest
diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
index 72f0637083f3..87383eaaae71 100644
--- a/pkgs/development/compilers/chicken/common/chicken.nix
+++ b/pkgs/development/compilers/chicken/common/chicken.nix
@@ -55,9 +55,20 @@ stdenv.mkDerivation (finalAttrs: {
   # phase.
   dontConfigure = true;
 
+  # Compiled programs link to libchicken, which records where the runtime's
+  # repository and data are, so those go to the lib output, and programs refer
+  # to that alone. The rest refers to the C compiler, by chicken-config.h.
+  outputs = [
+    "out"
+    "lib"
+  ];
+
   makeFlags = [
     "PLATFORM=${platform}"
     "PREFIX=$(out)"
+    "LIBDIR=$(lib)/lib"
+    "DATADIR=$(lib)/share/chicken"
+    "DOCDIR=$(out)/share/chicken/doc"
     "C_COMPILER=$(CC)"
     "CXX_COMPILER=$(CXX)"
   ]
@@ -79,6 +90,12 @@ stdenv.mkDerivation (finalAttrs: {
     darwin.autoSignDarwinBinariesHook
   ];
 
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+  # On platforms that need relinking, the install-bin target deletes
+  # libchicken.so and relinks it, racing with install-libs, which installs it.
+  enableParallelInstalling = false;
+
   # Neither release's test suite survives the Darwin sandbox, for a different
   # reason each: CHICKEN 5's runtests.sh drives the compiler through
   # /usr/bin/env, which the sandbox denies, and CHICKEN 6's csc tests run
