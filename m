From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/62] ocamlPackages.smbc: init at 0.6.1-unstable-2022-06-03
Date: Sun, 27 Sep 2026 12:04:56 +0000
Message-ID: <567461.patch.8ad8dbcafecf@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/8ad8dbcafecf7bcc74e8685b5479f4d609015541
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add tip-parser as a small dependency, but don't expose it as an
ocamlPackage as it is archived upstream
---
 .../ocaml-modules/smbc/default.nix            | 73 +++++++++++++++++++
 .../smbc/fix-menhir-and-deps.patch            | 30 ++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/smbc/default.nix
 create mode 100644 pkgs/development/ocaml-modules/smbc/fix-menhir-and-deps.patch

diff --git a/pkgs/development/ocaml-modules/smbc/default.nix b/pkgs/development/ocaml-modules/smbc/default.nix
new file mode 100644
index 000000000000..f9b0e5369583
--- /dev/null
+++ b/pkgs/development/ocaml-modules/smbc/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  containers,
+  iter,
+  msat,
+  menhir,
+  result,
+}:
+
+let
+  tip-parser = buildDunePackage {
+    pname = "tip-parser";
+    version = "0.6-unstable-2019-06-14";
+
+    minimalOCamlVersion = "4.03";
+
+    src = fetchFromGitHub {
+      owner = "c-cube";
+      repo = "tip-parser";
+      rev = "7d2bad590db96a2aff7815e75ccf1a51e887d326";
+      hash = "sha256-y4fYh7TXrOaCLZJGar3sj/CTY7lJP9vRXqz9dDwFeGI=";
+    };
+
+    nativeBuildInputs = [ menhir ];
+    propagatedBuildInputs = [ result ];
+
+    patches = [ ./fix-menhir-and-deps.patch ];
+
+    meta = {
+      description = "Obsolete parser for tip files";
+      homepage = "https://c-cube.github.io/tip-parser/";
+      license = lib.licenses.bsd2;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ sempiternal-aurora ];
+    };
+  };
+in
+
+buildDunePackage {
+  pname = "smbc";
+  version = "0.6.1-unstable-2022-06-23";
+
+  minimalOcamlVersion = "4.03";
+
+  src = fetchFromGitHub {
+    owner = "c-cube";
+    repo = "smbc";
+    rev = "930278367b0a4a46eb0378455fe78dc99fc3133e";
+    hash = "sha256-/etemk6bNeYzG6eijCU5rTJ4z9AhN/gtKWg8PmRlO1Q=";
+  };
+
+  buildInputs = [
+    containers
+    iter
+    msat
+    tip-parser
+  ];
+
+  passthru = {
+    inherit tip-parser;
+  };
+
+  meta = {
+    description = "Experimental model finder/SMT solver for functional programming.";
+    homepage = "https://nunchaku-inria.github.io/nunchaku/";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sempiternal-aurora ];
+    mainProgram = "smbc";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/smbc/fix-menhir-and-deps.patch b/pkgs/development/ocaml-modules/smbc/fix-menhir-and-deps.patch
new file mode 100644
index 000000000000..76d073391fc6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/smbc/fix-menhir-and-deps.patch
@@ -0,0 +1,30 @@
+--- a/dune-project
++++ b/dune-project
+@@ -1,2 +1,2 @@
+-(lang dune 1.1)
+-(using menhir 1.0)
++(lang dune 1.4)
++(using menhir 2.0)
+--- a/src/Tip_parser.mly
++++ b/src/Tip_parser.mly
+@@ -8,8 +8,10 @@
+    vim:set ft=yacc: *)
+ 
+ %{
+-  module A = Tip_ast
+-  module Loc = Tip_loc
++  open struct
++    module A = Tip_ast
++    module Loc = Tip_loc
++  end
+ %}
+ 
+ %token EOI
+--- a/src/dune
++++ b/src/dune
+@@ -6,4 +6,4 @@
+   (public_name tip-parser)
+   (wrapped false)
+   (flags :standard -safe-string -w +a-4-44@8)
+-  (libraries bytes result))
++  (libraries result))
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f8e7f16a1d61..834388b19223 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2055,6 +2055,8 @@ let
 
         slug = callPackage ../development/ocaml-modules/slug { };
 
+        smbc = callPackage ../development/ocaml-modules/smbc { };
+
         smtml = callPackage ../development/ocaml-modules/smtml {
           mdx = mdx.override { inherit logs; };
         };
