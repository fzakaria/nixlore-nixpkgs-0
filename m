From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.meshtasticd: add to `passthru` of `meshtasticd`
Date: Sun, 30 Nov 2025 09:12:44 +0000
Message-ID: <466509.patch.adf01438b650@nixpkgs.nixlore.dev>
In-Reply-To: <466509@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509/commits/adf01438b6506aebef2492c710815837465b976c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshtasticd/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/me/meshtasticd/package.nix b/pkgs/by-name/me/meshtasticd/package.nix
index c712324f9b65..0c72b014b9d0 100644
--- a/pkgs/by-name/me/meshtasticd/package.nix
+++ b/pkgs/by-name/me/meshtasticd/package.nix
@@ -30,6 +30,7 @@
   python3Packages,
   enableDefaultConfig ? false,
   meshtastic-web, # Only used when `enableDefaultConfig` is set to `true`.
+  nixosTests,
 }:
 
 assert builtins.isBool enableDefaultConfig;
@@ -151,6 +152,10 @@ stdenv.mkDerivation (finalAttrs: {
     version="${lib.versions.major finalAttrs.version}.${lib.versions.minor finalAttrs.version}.${lib.versions.patch finalAttrs.version}"
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) meshtasticd;
+  };
+
   meta = {
     description = "Meshtastic daemon for communicating with Meshtastic devices";
     longDescription = ''
