From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rocqPackages.relation-algebra: 1.9.0 -> 1.9.1
Date: Fri, 20 Nov 2026 10:31:32 +0000
Message-ID: <590801.patch.a0c4a9adc562@nixpkgs.nixlore.dev>
In-Reply-To: <590801@nixpkgs.nixlore.dev>
References: <590801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590801/commits/a0c4a9adc56263120afa2e97e0cec749d7edf3d0
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/relation-algebra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/relation-algebra/default.nix b/pkgs/development/rocq-modules/relation-algebra/default.nix
index 0d6fb9c22ebd..1f654f2b4c2f 100644
--- a/pkgs/development/rocq-modules/relation-algebra/default.nix
+++ b/pkgs/development/rocq-modules/relation-algebra/default.nix
@@ -19,6 +19,7 @@ mkRocqDerivation {
     in
     with lib.versions;
     lib.switch rocq-core.rocq-version [
+      (case (isEq "9.2") "1.9.1")
       (case (isEq "9.2") "1.9.0")
       (case (range "9.0" "9.2") "1.8.1")
       (case (isEq "8.20") "1.7.11")
@@ -36,6 +37,7 @@ mkRocqDerivation {
 
   releaseRev = v: if lib.versions.range "1.7.6" "1.7.9" v then "v.${v}" else "v${v}";
 
+  release."1.9.1".hash = "sha256-SnSEdPajAcIgUzL0VKERXg6i+Lg2yJbNQYoJGNyfVYE=";
   release."1.9.0".hash = "sha256-VxeyxOhvyZzvJss93IFsoU/k6QinpepFUdIf8PG4V9A=";
   release."1.8.1".hash = "sha256-pVeoPt8z1StOfFu5ALCAAxKHecxVNTn9dBXt+nL5d2s=";
   release."1.8.0".hash = "sha256-RnY+a57KnStACteaT5dKQoCCH0qp7/W+4qoaApIilj0=";
