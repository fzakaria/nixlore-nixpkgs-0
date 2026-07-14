From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] rocqPackages.parseque: merge with coqPackages.parseque
Date: Tue, 14 Jul 2026 13:28:39 +0000
Message-ID: <541797.patch.11b5a8d23557@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797/commits/11b5a8d2355769ef9ab82a43f32302078d116570
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/parseque/default.nix          | 41 ---------------
 .../rocq-modules/parseque/default.nix         | 50 +++++++++++--------
 pkgs/top-level/coq-packages.nix               |  2 +-
 3 files changed, 29 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/development/coq-modules/parseque/default.nix

diff --git a/pkgs/development/coq-modules/parseque/default.nix b/pkgs/development/coq-modules/parseque/default.nix
deleted file mode 100644
index 98f8ab3f48e2..000000000000
--- a/pkgs/development/coq-modules/parseque/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  mkCoqDerivation,
-  coq,
-  version ? null,
-}:
-
-let
-  derivation = mkCoqDerivation {
-    pname = "parseque";
-    repo = "parseque";
-    owner = "rocq-community";
-
-    inherit version;
-    defaultVersion =
-      let
-        case = case: out: { inherit case out; };
-      in
-      lib.switch coq.coq-version [
-        (case (lib.versions.range "8.16" "8.20") "0.2.2")
-      ] null;
-
-    release."0.2.2".hash = "sha256-O50Rs7Yf1H4wgwb7ltRxW+7IF0b04zpfs+mR83rxT+E=";
-
-    releaseRev = v: "v${v}";
-
-    meta = {
-      description = "Total parser combinators in Coq/Rocq";
-      maintainers = with lib.maintainers; [ womeier ];
-      license = lib.licenses.mit;
-    };
-  };
-in
-# this is just a wrapper for rocqPackages.parseque for Rocq >= 9.0
-if coq.rocqPackages ? parseque then
-  coq.rocqPackages.parseque.override {
-    inherit version;
-    inherit (coq.rocqPackages) rocq-core;
-  }
-else
-  derivation
diff --git a/pkgs/development/rocq-modules/parseque/default.nix b/pkgs/development/rocq-modules/parseque/default.nix
index 874fc0cbe496..818e7d042adc 100644
--- a/pkgs/development/rocq-modules/parseque/default.nix
+++ b/pkgs/development/rocq-modules/parseque/default.nix
@@ -6,31 +6,37 @@
   version ? null,
 }:
 
-mkRocqDerivation {
-  pname = "parseque";
-  repo = "parseque";
-  owner = "rocq-community";
+let
+  derivation = mkRocqDerivation {
+    pname = "parseque";
+    repo = "parseque";
+    owner = "rocq-community";
 
-  inherit version;
-  defaultVersion =
-    let
-      case = case: out: { inherit case out; };
-    in
-    with lib.versions;
-    lib.switch rocq-core.rocq-version [
-      (case (range "9.0" "9.3") "0.3.1")
-    ] null;
+    inherit version;
+    defaultVersion =
+      let
+        case = case: out: { inherit case out; };
+      in
+      lib.switch rocq-core.rocq-version [
+        (case (lib.versions.range "9.0" "9.3") "0.3.1")
+        (case (lib.versions.range "8.16" "8.20") "0.2.2")
+      ] null;
 
-  release."0.3.0".sha256 = "sha256-W2eenv5Q421eVn2ubbninFmmdT875f3w/Zs7yGHUKP4=";
-  release."0.3.1".sha256 = "sha256-t7nHpHl6E3iXkhMO0A53URmKVpWENjf/VODVXjD9Y1A=";
+    release."0.2.2".hash = "sha256-O50Rs7Yf1H4wgwb7ltRxW+7IF0b04zpfs+mR83rxT+E=";
+    release."0.3.0".sha256 = "sha256-W2eenv5Q421eVn2ubbninFmmdT875f3w/Zs7yGHUKP4=";
+    release."0.3.1".sha256 = "sha256-t7nHpHl6E3iXkhMO0A53URmKVpWENjf/VODVXjD9Y1A=";
 
-  propagatedBuildInputs = [ stdlib ];
+    propagatedBuildInputs = [ stdlib ];
 
-  releaseRev = v: "v${v}";
+    releaseRev = v: "v${v}";
 
-  meta = {
-    description = "Total parser combinators in Rocq";
-    maintainers = with lib.maintainers; [ womeier ];
-    license = lib.licenses.mit;
+    useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "0.2.2" v;
+
+    meta = {
+      description = "Total parser combinators in Rocq";
+      maintainers = with lib.maintainers; [ womeier ];
+      license = lib.licenses.mit;
+    };
   };
-}
+in
+derivation
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index e68503b17fe6..c87842d8c4ff 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -215,7 +215,7 @@ let
       paco = callPackage ../development/coq-modules/paco { };
       paramcoq = callPackage ../development/coq-modules/paramcoq { };
       parsec = callPackage ../development/coq-modules/parsec { };
-      parseque = callPackage ../development/coq-modules/parseque { };
+      parseque = callPackage ../development/rocq-modules/parseque { };
       pocklington = callPackage ../development/coq-modules/pocklington { };
       QuickChick = callPackage ../development/coq-modules/QuickChick { };
       reglang = callPackage ../development/coq-modules/reglang { };
