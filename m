From: "Carl Sverre" <82591+carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snouty: 0.8.0 -> 0.9.1
Date: Thu, 05 Nov 2026 04:16:30 +0000
Message-ID: <583454.patch.6b18644598e1@nixpkgs.nixlore.dev>
In-Reply-To: <583454@nixpkgs.nixlore.dev>
References: <583454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583454/commits/6b18644598e16220584d34ec3b7554fb96f86371
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/antithesishq/snouty/releases/tag/v0.9.1

Since 0.9.0, the API client loads the system CA certificates when it
starts. The build sandbox has none, so the tests need `cacert`.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sn/snouty/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 51695f795123..6519351678d3 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   openssl,
   writableTmpDirAsHomeHook,
+  cacert,
   podman,
   docker-compose,
   gitMinimal,
@@ -16,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snouty";
-  version = "0.8.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "antithesishq";
     repo = "snouty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RUSYb5og2onduZ/FkSQn4PvcOYb6sm2HPKt14Is1K0g=";
+    hash = "sha256-wm0AtZr63kiuyQ7QfNFaGiSx48jbn2XkbDeE7VyvcOY=";
   };
 
-  cargoHash = "sha256-x7BHcMkbt9130T5Wwv/ujtp8+3cw9RcOroCafQZwFlQ=";
+  cargoHash = "sha256-hYnPz3aMS9iEWepJ3LEW0fr274LRgsWw2cnqCjsjDrQ=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -49,6 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
+    cacert
     podman
     docker-compose
     gitMinimal
