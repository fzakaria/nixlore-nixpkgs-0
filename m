From: "Arthur Azevedo de Amorim" <arthur.aa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.VST: 2.15 -> 2.16
Date: Sat, 28 Feb 2026 00:05:25 +0000
Message-ID: <495033.patch.52f1e7f6ac74@nixpkgs.nixlore.dev>
In-Reply-To: <495033@nixpkgs.nixlore.dev>
References: <495033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495033/commits/52f1e7f6ac747b5e01f0cdd048a37e70d5838b7f
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/development/coq-modules/VST/default.nix

Co-authored-by: Pierre Roux <pierre.roux@onera.fr>

Remove redundant CompCert version pick.

Always ignore Rocq and CompCert versions in VST checks.
---
 pkgs/development/coq-modules/VST/default.nix | 11 ++++++-----
 pkgs/top-level/coq-packages.nix              |  4 ----
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/coq-modules/VST/default.nix b/pkgs/development/coq-modules/VST/default.nix
index dbfab7fc838e..382e27c45004 100644
--- a/pkgs/development/coq-modules/VST/default.nix
+++ b/pkgs/development/coq-modules/VST/default.nix
@@ -38,6 +38,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
+      (case (range "9.0" "9.1") "2.16")
       (case (range "8.19" "8.20") "2.15")
       (case (range "8.15" "8.19") "2.14")
       (case (range "8.15" "8.17") "2.13")
@@ -45,6 +46,7 @@ mkCoqDerivation {
       (case (range "8.13" "8.15") "2.9")
       (case (range "8.12" "8.13") "2.8")
     ] null;
+  release."2.16".sha256 = "sha256-/IlFLiojtuENHE9d+j55Z2rYw5HUkltwVim75w/UFVE=";
   release."2.15".sha256 = "sha256-51k2W4efMaEO4nZ0rdkRT9rA8ZJLpot1YpFmd6RIAXw=";
   release."2.14".sha256 = "sha256-NHc1ZQ2VmXZy4lK2+mtyeNz1Qr9Nhj2QLxkPhhQB7Iw=";
   release."2.13".sha256 = "sha256-i6rvP3cpayBln5KHZOpeNfraYU5h0O9uciBQ4jRH4XA=";
@@ -62,10 +64,9 @@ mkCoqDerivation {
   ''
   +
     lib.optionalString
-      (coq.coq-version != null && coq.coq-version != "dev" && lib.versions.isLe "8.20" coq.coq-version)
+      (coq.coq-version != null && coq.coq-version != "dev" && lib.versions.isLe "9.1" coq.coq-version)
       ''
         substituteInPlace Makefile \
-          --replace-fail 'COQVERSION= ' 'COQVERSION= 8.20.1 or-else 8.19.2 or-else 8.17.1 or-else 8.16.1 or-else 8.16.0 or-else 8.15.2 or-else 8.15.1 or-else '\
           --replace-fail 'FLOYD_FILES=' 'FLOYD_FILES= ${toString extra_floyd_files}'
       '';
 
@@ -74,9 +75,9 @@ mkCoqDerivation {
     "COMPCERT=inst_dir"
     "COMPCERT_INST_DIR=${compcert.lib}/lib/coq/${coq.coq-version}/user-contrib/compcert"
     "INSTALLDIR=$(out)/lib/coq/${coq.coq-version}/user-contrib/VST"
-  ]
-  ++ lib.optional (coq.coq-version == "dev") "IGNORECOQVERSION=true"
-  ++ lib.optional (coq.coq-version == "dev") "IGNORECOMPCERTVERSION=true";
+    "IGNORECOQVERSION=true"
+    "IGNORECOMPCERTVERSION=true"
+  ];
 
   postInstall = ''
     for d in msl veric floyd sepcomp progs64
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index eff8239c40b2..95339ffaf60e 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -252,10 +252,6 @@ let
             version =
               with lib.versions;
               lib.switch self.coq.version [
-                {
-                  case = range "8.19" "8.20";
-                  out = "3.15";
-                }
                 {
                   case = range "8.15" "8.18";
                   out = "3.13.1";
