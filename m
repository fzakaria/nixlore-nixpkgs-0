From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizinc: update gecode to 6.3.0
Date: Tue, 19 Aug 2025 09:54:35 +0000
Message-ID: <434949.patch.aac41acc989e@nixpkgs.nixlore.dev>
In-Reply-To: <434949@nixpkgs.nixlore.dev>
References: <434949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434949/commits/aac41acc989e9738e8525117c67883f6da703efd
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/minizinc/default.nix    | 18 +++++++++++++++++-
 .../tools/minizinc/simple-test/default.nix     |  7 ++++---
 .../tools/minizinc/simple-test/nqueens.mzn     |  9 +++++++++
 3 files changed, 30 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/tools/minizinc/simple-test/nqueens.mzn

diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
index 0a2c19584880..d055b8bf4a38 100644
--- a/pkgs/development/tools/minizinc/default.nix
+++ b/pkgs/development/tools/minizinc/default.nix
@@ -13,6 +13,22 @@
   zlib,
 }:
 
+let
+  gecode_6_3_0 = gecode.overrideAttrs (_: {
+    version = "6.3.0";
+    src = fetchFromGitHub {
+      owner = "gecode";
+      repo = "gecode";
+      rev = "f7f0d7c273d6844698f01cec8229ebe0b66a016a";
+      hash = "sha256-skf2JEtNkRqEwfHb44WjDGedSygxVuqUixskTozi/5k=";
+    };
+    patches = [ ];
+  });
+in
+let
+  gecode = gecode_6_3_0;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizinc";
   version = "2.9.3";
@@ -42,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/minizinc/solvers/
     jq \
       '.version = "${gecode.version}"
-       | .mznlib = "${gecode}/share/gecode/mznlib"
+       | .mznlib = "${gecode}/share/minizinc/gecode/"
        | .executable = "${gecode}/bin/fzn-gecode"' \
        ${./gecode.msc} \
        >$out/share/minizinc/solvers/gecode.msc
diff --git a/pkgs/development/tools/minizinc/simple-test/default.nix b/pkgs/development/tools/minizinc/simple-test/default.nix
index ee813e09cf00..377b61be3756 100644
--- a/pkgs/development/tools/minizinc/simple-test/default.nix
+++ b/pkgs/development/tools/minizinc/simple-test/default.nix
@@ -12,9 +12,10 @@ stdenv.mkDerivation {
   dontInstall = true;
 
   buildCommand = ''
-    minizinc --solver gecode ${./aust.mzn}
-    minizinc --solver cbc ${./loan.mzn} ${./loan1.dzn}
-    touch $out
+    mkdir -p $out
+    minizinc --solver gecode ${./aust.mzn} | tee $out/aust.log
+    minizinc --solver gecode ${./nqueens.mzn} | tee $out/nqueens.log
+    minizinc --solver cbc ${./loan.mzn} ${./loan1.dzn} | tee $out/loan.log
   '';
 
   meta.timeout = 10;
diff --git a/pkgs/development/tools/minizinc/simple-test/nqueens.mzn b/pkgs/development/tools/minizinc/simple-test/nqueens.mzn
new file mode 100644
index 000000000000..684702dec11a
--- /dev/null
+++ b/pkgs/development/tools/minizinc/simple-test/nqueens.mzn
@@ -0,0 +1,9 @@
+int: n = 8; % The number of queens.
+
+array [1..n] of var 1..n: q;
+
+include "alldifferent.mzn";
+
+constraint alldifferent(q);
+constraint alldifferent(i in 1..n)(q[i] + i);
+constraint alldifferent(i in 1..n)(q[i] - i);
