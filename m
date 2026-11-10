From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxmf-rs: 0.9.8 -> 0.16.1
Date: Tue, 10 Nov 2026 07:30:36 +0000
Message-ID: <585968.patch.428f857e5730@nixpkgs.nixlore.dev>
In-Reply-To: <585968@nixpkgs.nixlore.dev>
References: <585968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585968/commits/428f857e57302bfc02a7dd5937b7e99ea085513a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FreeTAKTeam/LXMF-rs/releases/tag/v0.16.1
---
 pkgs/by-name/lx/lxmf-rs/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lx/lxmf-rs/package.nix b/pkgs/by-name/lx/lxmf-rs/package.nix
index 86facd808d7e..c5242cf3cf62 100644
--- a/pkgs/by-name/lx/lxmf-rs/package.nix
+++ b/pkgs/by-name/lx/lxmf-rs/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  aws-lc,
   bzip2,
   dbus,
   sqlite,
@@ -13,17 +14,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lxmf-rs";
-  version = "0.9.8";
+  version = "0.16.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "FreeTAKTeam";
     repo = "LXMF-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yV/SAtpiL5hu5CVcI2dqtIt/gGTCQzaYtG9tV9tM7A0=";
+    hash = "sha256-coav7FViynJVNx2oejup541mGgLVVEQoTzALLtDDYNc=";
   };
 
-  cargoHash = "sha256-RKVHLKjfukNwIXsAz4CnJDy1oOM4McQeE31Ch+WHc5w=";
+  cargoHash = "sha256-RoLKwEkZ5AkLbdmEfZ/qOoCLusNeo/5eRIYrVkqCZhg=";
 
   cargoBuildFlags = [
     "--workspace"
@@ -37,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     bzip2
     dbus
     sqlite
