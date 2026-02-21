From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] switch-to-configuration-ng: add switchTest to passthru.tests
Date: Sat, 21 Feb 2026 07:05:30 +0000
Message-ID: <492685.patch.bf9678d7a797@nixpkgs.nixlore.dev>
In-Reply-To: <492685@nixpkgs.nixlore.dev>
References: <492685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492685/commits/bf9678d7a7970195e6f65f9bc4aa48f64d423dbb
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes ofborg more helpful in CI.

(cherry picked from commit b60442013aa525b3652118272e57423657eb7f9c)
---
 pkgs/by-name/sw/switch-to-configuration-ng/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
index 0102d0d57cc0..e398f86e79a5 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
@@ -3,6 +3,7 @@
   clippy,
   dbus,
   lib,
+  nixosTests,
   pkg-config,
   rustPlatform,
 }:
@@ -29,6 +30,8 @@ rustPlatform.buildRustPackage {
     cargo clippy -- -Dwarnings
   '';
 
+  passthru.tests = { inherit (nixosTests) switchTest; };
+
   meta = {
     description = "NixOS switch-to-configuration program";
     mainProgram = "switch-to-configuration";
