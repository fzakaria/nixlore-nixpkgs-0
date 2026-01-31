From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: remove superfluous enableParallelBuilding for mkCoqDerivation
Date: Sat, 31 Jan 2026 20:29:54 +0000
Message-ID: <485720.patch.1a366f9fc1f7@nixpkgs.nixlore.dev>
In-Reply-To: <485720@nixpkgs.nixlore.dev>
References: <485720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485720/commits/1a366f9fc1f7d23832a9a9c9ec34dced1a4b9b7d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/compcert/default.nix | 2 --
 pkgs/development/coq-modules/interval/default.nix | 1 -
 2 files changed, 3 deletions(-)

diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
index cea8a38b575e..168c229c7fe5 100644
--- a/pkgs/development/coq-modules/compcert/default.nix
+++ b/pkgs/development/coq-modules/compcert/default.nix
@@ -91,8 +91,6 @@ let
       MenhirLib
     ];
 
-    enableParallelBuilding = true;
-
     postPatch = ''
       substituteInPlace ./configure \
         --replace \$\{toolprefix\}ar 'ar' \
diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
index a0f65d94e37c..e7b4662f2c2b 100644
--- a/pkgs/development/coq-modules/interval/default.nix
+++ b/pkgs/development/coq-modules/interval/default.nix
@@ -68,7 +68,6 @@ mkCoqDerivation rec {
     ++ lib.optionals (lib.versions.isGe "4.2.0" defaultVersion) [ gnuplot_qt ];
   useMelquiondRemake.logpath = "Interval";
   mlPlugin = true;
-  enableParallelBuilding = true;
 
   meta = {
     description = "Tactics for simplifying the proofs of inequalities on expressions of real numbers for the Coq proof assistant";
