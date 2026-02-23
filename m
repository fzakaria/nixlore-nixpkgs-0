From: "Sebastian Kowalak" <skowalak@phoenixcontact-sb.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paisa: mark broken on darwin
Date: Mon, 23 Feb 2026 13:05:36 +0000
Message-ID: <493313.patch.4935ae7971b5@nixpkgs.nixlore.dev>
In-Reply-To: <493313@nixpkgs.nixlore.dev>
References: <493313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493313/commits/4935ae7971b5bb03b53b62d795038b2cc04c6c4c
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paisa/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/paisa/package.nix b/pkgs/by-name/pa/paisa/package.nix
index 5accc9c82040..0d5433b363be 100644
--- a/pkgs/by-name/pa/paisa/package.nix
+++ b/pkgs/by-name/pa/paisa/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
@@ -91,6 +92,11 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
+    # package is marked as broken on darwin, because due to upgrades to the
+    # darwin clang compiler the native node-addon-api cannot be built anymore.
+    # this can only be fixed by upstream upgrading dependencies (especially
+    # node-gyp and node-addon-api).
+    broken = stdenv.isDarwin;
     homepage = "https://paisa.fyi/";
     changelog = "https://github.com/ananthakumaran/paisa/releases/tag/v${finalAttrs.version}";
     description = "Personal finance manager, building on top of the ledger double entry accounting tool";
