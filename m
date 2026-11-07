From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipv8-rust-tunnels: fix build with sys libs
Date: Sat, 07 Nov 2026 05:17:49 +0000
Message-ID: <584281.patch.ab467355c9cb@nixpkgs.nixlore.dev>
In-Reply-To: <584281@nixpkgs.nixlore.dev>
References: <584281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584281/commits/ab467355c9cb59dfb2a7e4479fe387126d970253
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/ipv8-rust-tunnels/default.nix           | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
index e0568f2b2a88..54bb8b3e3224 100644
--- a/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
+++ b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
@@ -4,6 +4,8 @@
   fetchPypi,
   perl,
   rustPlatform,
+  pkg-config,
+  openssl,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -32,6 +34,11 @@ buildPythonPackage (finalAttrs: {
     cargoSetupHook
     maturinBuildHook
     perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
   ];
 
   # Module has no tests
