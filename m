From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kftray: 0.35.2 -> 0.36.0
Date: Fri, 27 Nov 2026 03:05:16 +0000
Message-ID: <593949.patch.41645d98390b@nixpkgs.nixlore.dev>
In-Reply-To: <593949@nixpkgs.nixlore.dev>
References: <593949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593949/commits/41645d98390b9acd3474f5ae1eb1a634b0afbc8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kf/kftray/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kf/kftray/package.nix b/pkgs/by-name/kf/kftray/package.nix
index 12e853aeb54e..371c1a2aef15 100644
--- a/pkgs/by-name/kf/kftray/package.nix
+++ b/pkgs/by-name/kf/kftray/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (
       substituteInPlace crates/kftray-helper/src/network.rs \
         --replace-fail '"/sbin/ip"' '"${lib.getExe' iproute2 "ip"}"'
     '';
-    cargoHash = finalAttrs.cargoDeps.hash or "sha256-5XLxYcdInGOMWzx0x8NM6wZdliv64xsuLI9qdxLjhpk=";
+    cargoHash = finalAttrs.cargoDeps.hash or "sha256-81jl8EZpTwA9GkwO2UEfKGMWQakv5LPj86qAdkBE110=";
     kftrayBinaries = rustPlatform.buildRustPackage {
       pname = "kftray-binaries";
       cargoBuildFlags = [
@@ -69,13 +69,13 @@ stdenv.mkDerivation (
   in
   {
     pname = "kftray";
-    version = "0.35.2";
+    version = "0.36.0";
 
     src = fetchFromGitHub {
       owner = "hcavarsan";
       repo = "kftray";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-COOxLWgJE2qSdxdVW9oQsbjpEsK05dumgosvXBchTtU=";
+      hash = "sha256-fsUCurLuTr+D5zN3U1A+VWjdWKPL4tVzFhrHhAsK4dk=";
     };
 
     cargoRoot = "./";
@@ -93,7 +93,7 @@ stdenv.mkDerivation (
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 4;
-      hash = "sha256-AVzeVI4KLarlVuYvF6WbW3gDUrv3wHw2JrJDoByASLA=";
+      hash = "sha256-E8WOJEDNY7a2jb1OAWUTzc7OvRNelCVAti9MXxZlcb0=";
     };
 
     buildInputs = [
