From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lix: remove instances of double callPackage
Date: Tue, 07 Jul 2026 00:42:48 +0000
Message-ID: <539110.patch.80dac2b65b07@nixpkgs.nixlore.dev>
In-Reply-To: <539110@nixpkgs.nixlore.dev>
References: <539110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539110/commits/80dac2b65b07947f1033e4b7912685aa875859d9
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 392320cb4d02..61ae345b44c0 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -91,13 +91,11 @@ let
           };
 
           # NOTE: The `common-*.nix` helpers contain a top-level function which
-          # takes the Lix source to build and version information. We use the
-          # outer `callPackage` for that.
-          #
+          # takes the Lix source to build and version information.
           # That *returns* another function which takes the actual build
           # dependencies, and that uses the new scope's `self.callPackage` so
           # that `nix-eval-jobs` can be built against the correct `lix` version.
-          lix = self.callPackage (callPackage ./common-lix.nix lix-args) {
+          lix = self.callPackage (import ./common-lix.nix (lix-args // { inherit lib; })) {
             stdenv = lixStdenv;
           };
 
@@ -129,9 +127,11 @@ let
             nix = self.lix;
           };
 
-          nix-eval-jobs = self.callPackage (callPackage ./common-nix-eval-jobs.nix nix-eval-jobs-args) {
-            stdenv = lixStdenv;
-          };
+          nix-eval-jobs =
+            self.callPackage (import ./common-nix-eval-jobs.nix (nix-eval-jobs-args // { inherit lib; }))
+              {
+                stdenv = lixStdenv;
+              };
 
           nix-fast-build = nix-fast-build.override {
             inherit (self) nix-eval-jobs;
