From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: apply patch for CVE-2025-54238
Date: Mon, 18 Aug 2025 11:31:42 +0000
Message-ID: <434705.patch.30cdb644fee9@nixpkgs.nixlore.dev>
In-Reply-To: <434705@nixpkgs.nixlore.dev>
References: <434705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434705/commits/30cdb644fee9c2c5aff31b2a40e55fd0c37ab5c7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-gq96-8w38-hhj2

Applied the patch directly, the changelogs of recent versions mention breaking changes.
---
 pkgs/by-name/li/librenms/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index becb2c17bf2e..d5f06af9a804 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   unixtools,
   php82,
   python3,
@@ -38,6 +39,15 @@ phpPackage.buildComposerProject2 rec {
 
   vendorHash = "sha256-t/3wBSXJJHqbGR1iKF4zC2Ia99gXNlanabR/iPPlHqw=";
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/advisories/GHSA-gq96-8w38-hhj2
+      name = "CVE-2025-54138.patch";
+      url = "https://github.com/librenms/librenms/commit/ec89714d929ef0cf2321957ed9198b0f18396c81.patch";
+      hash = "sha256-UJy0AZXpvowvjSnJy7m4Z5JPoYWjydUg1R+jz/Pl1s0=";
+    })
+  ];
+
   php = phpPackage;
 
   buildInputs = [
