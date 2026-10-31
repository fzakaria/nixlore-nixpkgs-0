From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] trusttunnel-endpoint: use system aws-lc
Date: Sat, 31 Oct 2026 21:26:40 +0000
Message-ID: <581545.patch.f714166ba2e6@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545/commits/f714166ba2e671d98ad910b42427460b5330cd3b
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs __darwinAllowLocalNetworking, otherwise tests would fail on darwin.
---
 pkgs/by-name/tr/trusttunnel-endpoint/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tr/trusttunnel-endpoint/package.nix b/pkgs/by-name/tr/trusttunnel-endpoint/package.nix
index b8bcd14c800a..45a5fc86c446 100644
--- a/pkgs/by-name/tr/trusttunnel-endpoint/package.nix
+++ b/pkgs/by-name/tr/trusttunnel-endpoint/package.nix
@@ -6,6 +6,8 @@
   boringssl,
   cacert,
   python3,
+  aws-lc,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -43,10 +45,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
+    pkg-config
   ];
 
   buildInputs = [
     boringssl
+    aws-lc
   ];
 
   nativeCheckInputs = [
@@ -54,6 +58,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     python3
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
