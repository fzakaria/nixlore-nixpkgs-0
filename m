From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nanomq: use nix-update-script
Date: Thu, 23 Apr 2026 09:48:50 +0000
Message-ID: <512731.patch.64cbaaec1302@nixpkgs.nixlore.dev>
In-Reply-To: <512731@nixpkgs.nixlore.dev>
References: <512731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512731/commits/64cbaaec1302a64fb8a4f2b5c5cdb5cda225c9f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e39e5cfbf66e7827cc93b8dacc3a490353a2c2a)
---
 pkgs/by-name/na/nanomq/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/na/nanomq/package.nix b/pkgs/by-name/na/nanomq/package.nix
index 79ffc1fee52e..fe21998606af 100644
--- a/pkgs/by-name/na/nanomq/package.nix
+++ b/pkgs/by-name/na/nanomq/package.nix
@@ -13,6 +13,7 @@
   zeromq,
   flex,
   bison,
+  nix-update-script,
 
   # for tests
   python3,
@@ -120,6 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   passthru.tests = {
     withInstallChecks = finalAttrs.finalPackage.overrideAttrs (_: {
       doInstallCheck = true;
