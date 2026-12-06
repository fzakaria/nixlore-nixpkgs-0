From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/53] kafka-delta-ingest: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:24 +0000
Message-ID: <598188.patch.2d6393ef83cd@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/2d6393ef83cd55e498ada6a64b78824bbc104465
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kafka-delta-ingest/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ka/kafka-delta-ingest/package.nix b/pkgs/by-name/ka/kafka-delta-ingest/package.nix
index 10358309fbcd..725960054fa4 100644
--- a/pkgs/by-name/ka/kafka-delta-ingest/package.nix
+++ b/pkgs/by-name/ka/kafka-delta-ingest/package.nix
@@ -11,6 +11,7 @@
   # these are features in the cargo, where one may be disabled to reduce the final size
   enableS3 ? true,
   enableAzure ? true,
+  nix-update-script,
 }:
 
 assert lib.assertMsg (enableS3 || enableAzure) "Either S3 or azure support needs to be enabled";
@@ -56,6 +57,13 @@ rustPlatform.buildRustPackage {
   # many tests seem to require a running kafka instance
   doCheck = false;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--generate-lockfile"
+    ];
+  };
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Highly efficient daemon for streaming data from Kafka into Delta Lake";
