From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.simple-io: 1.11.0 -> 1.12.0
Date: Wed, 25 Nov 2026 10:47:27 +0000
Message-ID: <592979.patch.0f718d15ed24@nixpkgs.nixlore.dev>
In-Reply-To: <592979@nixpkgs.nixlore.dev>
References: <592979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592979/commits/0f718d15ed24136d76eb1034658409cac2a09059
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/simple-io/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/rocq-modules/simple-io/default.nix b/pkgs/development/rocq-modules/simple-io/default.nix
index 4a92feef93c1..ce28fd57fbc6 100644
--- a/pkgs/development/rocq-modules/simple-io/default.nix
+++ b/pkgs/development/rocq-modules/simple-io/default.nix
@@ -23,10 +23,12 @@
       in
       with lib.versions;
       lib.switch coq.coq-version [
+        (case (range "9.2" "9.2") "1.12.0")
         (case (range "8.20" "9.1") "1.11.0")
         (case (range "8.11" "8.16") "1.8.0")
         (case (range "8.10" "8.13") "1.3.0")
       ] null;
+    release."1.12.0".hash = "sha256-x+xtC7JZ23fF+gQRY60D7MLoAqnvDPs/BKmdGSvBHOE=";
     release."1.11.0".hash = "sha256-sgbH7eI4TPHOQ5qBvM6x7G3j8B40HSEMEzFaN1G9VEw=";
     release."1.10.0".hash = "sha256-67cBhLvRMWLWBL7NXK1zZTQC4PtSKu9qtesU4SqKkOw=";
     release."1.8.0".hash = "sha256-3ADNeXrBIpYRlfUW+LkLHUWV1w1HFrVc/TZISMuwvRY=";
@@ -48,6 +50,9 @@
 
     useDuneifVersion = v: (lib.versionAtLeast v "1.10.0" || v == "dev");
 
+    opam-nameVersion =
+      v: if lib.versionAtLeast v "1.12.0" || v == "dev" then "rocq-simple-io" else "coq-simple-io";
+
     passthru.tests.HelloWorld = callPackage ./test.nix { };
 
     meta = {
