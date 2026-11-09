From: "Nivalux" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqttui: add aws-lc to build inputs
Date: Mon, 09 Nov 2026 08:45:55 +0000
Message-ID: <585318.patch.9f6547095e98@nixpkgs.nixlore.dev>
In-Reply-To: <585318@nixpkgs.nixlore.dev>
References: <585318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585318/commits/9f6547095e98f77f3eb476ce9e57f18698ea54f9
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustPlatform.cargoSetupHook forces AWS_LC_SYS_USE_SYSTEM=1, so aws-lc-sys
no longer builds AWS-LC from source and requires it as a system library.

Part of https://github.com/NixOS/nixpkgs/issues/570938

Assisted-by: pi:qwen3.8-fn
---
 pkgs/by-name/mq/mqttui/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mq/mqttui/package.nix b/pkgs/by-name/mq/mqttui/package.nix
index c4c480e483dc..387779f301a0 100644
--- a/pkgs/by-name/mq/mqttui/package.nix
+++ b/pkgs/by-name/mq/mqttui/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-wRkErkRm7cA/LWFhjQE4bwd4+mWANxZrZjj2CSfwshc=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   meta = {
     description = "Terminal client for MQTT";
     homepage = "https://github.com/EdJoPaTo/mqttui";
