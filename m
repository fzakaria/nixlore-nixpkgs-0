From: "Bert Proesmans" <bproesmans@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/windmill: Passthrough nixos tests in package recipe
Date: Mon, 10 Nov 2025 18:00:14 +0000
Message-ID: <460410.patch.90a95db9eca7@nixpkgs.nixlore.dev>
In-Reply-To: <460410@nixpkgs.nixlore.dev>
References: <460410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460410/commits/90a95db9eca7f2f6624a3974a85d1c14df527823
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windmill/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index 4c7077de83ba..66cbeea725d7 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -42,6 +42,7 @@
   coreutils,
   withEnterpriseFeatures ? false,
   withClosedSourceFeatures ? false,
+  nixosTests,
 }:
 
 let
@@ -243,6 +244,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./update-ui_builder.sh
   ];
 
+  passthru.tests = lib.optionalAttrs (stdenv.hostPlatform.isLinux) nixosTests.windmill;
+
   meta = {
     changelog = "https://github.com/windmill-labs/windmill/blob/${src.rev}/CHANGELOG.md";
     description = "Open-source developer platform to turn scripts into workflows and UIs";
