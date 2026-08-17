From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grav: mark as vulnerable and recommend grav_2
Date: Mon, 17 Aug 2026 17:22:16 +0000
Message-ID: <553677.patch.ae29f8f7eb8f@nixpkgs.nixlore.dev>
In-Reply-To: <553677@nixpkgs.nixlore.dev>
References: <553677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553677/commits/ae29f8f7eb8f3548b618797216dd156ab5ffbd43
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 -
 pkgs/by-name/gr/grav/package.nix | 25 ++++++++++++++++++++-----
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e7276e362108..dcc398ed4064 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -783,7 +783,6 @@ in
   grafana = handleTest ./grafana { };
   grafana-to-ntfy = runTest ./grafana-to-ntfy.nix;
   graphite = runTest ./graphite.nix;
-  grav = runTest ./web-apps/grav.nix;
   graylog = runTest ./graylog.nix;
   greetd-no-shadow = runTest ./greetd-no-shadow.nix;
   grocy = runTest ./grocy.nix;
diff --git a/pkgs/by-name/gr/grav/package.nix b/pkgs/by-name/gr/grav/package.nix
index f8e2888e4cc2..0e437d3fc35d 100644
--- a/pkgs/by-name/gr/grav/package.nix
+++ b/pkgs/by-name/gr/grav/package.nix
@@ -2,7 +2,6 @@
   stdenvNoCC,
   lib,
   fetchzip,
-  nixosTests,
 }:
 
 let
@@ -12,6 +11,10 @@ stdenvNoCC.mkDerivation {
   pname = "grav";
   inherit version;
 
+  # This is the final version in the version 1 series. If any patch release
+  # occurs, it should be manually updated.
+  #
+  # nixpkgs-update: no auto update
   src = fetchzip {
     url = "https://github.com/getgrav/grav/releases/download/${version}/grav-admin-v${version}.zip";
     hash = "sha256-6cQotHwIwWFR5phFQI9r79jpd+iYA1HpFBbYIzEVBsc=";
@@ -30,14 +33,26 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    grav = nixosTests.grav;
-  };
-
   meta = {
     description = "Fast, simple, and flexible, file-based web platform";
     homepage = "https://getgrav.com";
     maintainers = with lib.maintainers; [ rycee ];
     license = lib.licenses.mit;
+    knownVulnerabilities = [
+      ''
+        Grav 1 contains a number of known vulnerabilities, please upgrade to Grav 2.
+        This can be done by following the migration instructions[1].
+
+        Note, unfortunately using the automatic migration plugin does not work
+        since it cannot write to the Nix store.
+
+        If you use the NixOS module, then add
+
+          service.grav.package = pkgs.grav_2;
+
+        to your configuration to use Grav 2 after you have migrated your site.
+
+        [1]: https://learn.getgrav.org/20/migration/manual-migration.''
+    ];
   };
 }
