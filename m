From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] martin: add updateScript
Date: Fri, 10 Apr 2026 19:50:29 +0000
Message-ID: <508728.patch.456ab429bb59@nixpkgs.nixlore.dev>
In-Reply-To: <508728@nixpkgs.nixlore.dev>
References: <508728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508728/commits/456ab429bb599f918afbf853808e3b299e56e2ed
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/martin/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
index 6a719c8abfff..fcc5984cb08a 100644
--- a/pkgs/by-name/ma/martin/package.nix
+++ b/pkgs/by-name/ma/martin/package.nix
@@ -11,6 +11,7 @@
   openssl,
   postgresql,
   postgresqlTestHook,
+  nix-update-script,
 }:
 
 let
@@ -127,6 +128,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     MLN_CORE_LIBRARY_HEADERS_PATH = "${mlnHeaders}";
   };
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=martin-v(.*)"
+      "--subpackage=webui"
+    ];
+  };
+
   meta = {
     description = "Blazing fast and lightweight PostGIS vector tiles server";
     homepage = "https://martin.maplibre.org/";
