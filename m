From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] secretive: add updateScript
Date: Tue, 01 Dec 2026 17:45:52 +0000
Message-ID: <596199.patch.08eaa94fed90@nixpkgs.nixlore.dev>
In-Reply-To: <596199@nixpkgs.nixlore.dev>
References: <596199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596199/commits/08eaa94fed906b7a3ef06721dcb60c0cf947c966
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/se/secretive/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/se/secretive/package.nix b/pkgs/by-name/se/secretive/package.nix
index af098e0e741d..6c399881f2a3 100644
--- a/pkgs/by-name/se/secretive/package.nix
+++ b/pkgs/by-name/se/secretive/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "secretive";
@@ -22,6 +23,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Store SSH keys in the Secure Enclave";
     homepage = "https://github.com/maxgoedjen/secretive";
