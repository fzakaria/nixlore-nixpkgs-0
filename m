From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.*.nixpkgs-review: use lix's nix-eval-jobs
Date: Tue, 02 Jun 2026 00:04:15 +0000
Message-ID: <526938.patch.ac7cca77f8bd@nixpkgs.nixlore.dev>
In-Reply-To: <526938@nixpkgs.nixlore.dev>
References: <526938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526938/commits/ac7cca77f8bdac98d4f1d278f9b831284eae5925
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpkgs-review/package.nix    | 2 ++
 pkgs/tools/package-management/lix/default.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nixpkgs-review/package.nix b/pkgs/by-name/ni/nixpkgs-review/package.nix
index ff037e9b7549..7c5a910add3d 100644
--- a/pkgs/by-name/ni/nixpkgs-review/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-review/package.nix
@@ -1,3 +1,5 @@
+# If adding a dependency that depends on nix, please make sure that the
+# overrides in pkgs/tools/package-management/lix/default.nix are updated too.
 {
   lib,
   python3Packages,
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index b5ae38f161d3..d5a727521437 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -107,6 +107,7 @@ let
 
           nixpkgs-review = nixpkgs-review.override {
             nix = self.lix;
+            inherit (self) nix-eval-jobs;
           };
 
           # surprisingly nixpkgs-reviewFull.override { nix = self.lix; }
