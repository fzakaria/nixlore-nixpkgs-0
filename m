From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owntracks-frontend: add updateScript
Date: Fri, 20 Nov 2026 10:50:09 +0000
Message-ID: <590809.patch.c2f72cefd905@nixpkgs.nixlore.dev>
In-Reply-To: <590809@nixpkgs.nixlore.dev>
References: <590809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590809/commits/c2f72cefd905ba5d2e3a8e32b945304668416da5
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owntracks-frontend/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ow/owntracks-frontend/package.nix b/pkgs/by-name/ow/owntracks-frontend/package.nix
index 7f8b5b5ae170..5287631e2b95 100644
--- a/pkgs/by-name/ow/owntracks-frontend/package.nix
+++ b/pkgs/by-name/ow/owntracks-frontend/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -26,6 +27,8 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Web interface for OwnTracks";
     homepage = "https://github.com/owntracks/frontend";
