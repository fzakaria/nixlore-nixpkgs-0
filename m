From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] switch-to-configuration-ng: add switchTest to passthru.tests
Date: Fri, 13 Feb 2026 18:27:24 +0000
Message-ID: <490184.patch.b60442013aa5@nixpkgs.nixlore.dev>
In-Reply-To: <490184@nixpkgs.nixlore.dev>
References: <490184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490184/commits/b60442013aa525b3652118272e57423657eb7f9c
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes ofborg more helpful in CI.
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
