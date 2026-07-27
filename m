From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secretspec: 0.16.0 -> 0.17.0
Date: Mon, 27 Jul 2026 04:42:25 +0000
Message-ID: <546173.patch.f08dbb3fc7cc@nixpkgs.nixlore.dev>
In-Reply-To: <546173@nixpkgs.nixlore.dev>
References: <546173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546173/commits/f08dbb3fc7ccd5798885233d097473d956699ffa
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cachix/secretspec/releases/tag/v0.17.0
---
 pkgs/by-name/se/secretspec/package.nix | 28 +++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secretspec/package.nix b/pkgs/by-name/se/secretspec/package.nix
index 2e9b6f5429b3..753a3564641d 100644
--- a/pkgs/by-name/se/secretspec/package.nix
+++ b/pkgs/by-name/se/secretspec/package.nix
@@ -2,25 +2,47 @@
   lib,
   rustPlatform,
   fetchCrate,
+  fetchurl,
   pkg-config,
   dbus,
+  sops,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "secretspec";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-YiKud3dfw6QmZbKVCY9FD5vrxJs9bE6++BvEeaDUiEs=";
+    hash = "sha256-3UW0j5i+2r8yWaYYCtbdtiPJe8epLKeR1cpP35Bxko4=";
   };
 
-  cargoHash = "sha256-tXZ1KUjZWgddh8wD3oyeZWDe5XqdknyEQ0eu4LXPrf0=";
+  cargoHash = "sha256-I6HFcWPB5TUSMtnk+SEHMxiKlPBxHLrj8zgzEWllV2w=";
+
+  postPatch = ''
+    mkdir -p schema
+    cp ${
+      fetchurl {
+        url = "https://raw.githubusercontent.com/cachix/secretspec/v${finalAttrs.version}/schema/resolution-report.schema.json";
+        hash = "sha256-MDuWWa05hh3g5AtaJnoe6qDvf1XVO3C29zKJDm+f+h0=";
+      }
+    } schema/resolution-report.schema.json
+    substituteInPlace src/tests.rs \
+      --replace-fail '../../schema/resolution-report.schema.json' '../schema/resolution-report.schema.json'
+  '';
 
   nativeBuildInputs = [ pkg-config ];
+  nativeCheckInputs = [ sops ];
   buildInputs = [ dbus ];
 
+  preCheck = ''
+    export HOME="$TMPDIR"
+  '';
+
+  # A test binds to localhost, which requires an explicit Darwin sandbox exception.
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
