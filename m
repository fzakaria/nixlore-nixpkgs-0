From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] haunt: add `passthru.updateScript` via `gitUpdater`
Date: Sat, 19 Jul 2025 16:57:10 +0000
Message-ID: <426709.patch.0238ce441a5b@nixpkgs.nixlore.dev>
In-Reply-To: <426709@nixpkgs.nixlore.dev>
References: <426709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426709/commits/0238ce441a5b22007b7f60a6f185f4af2b9591a3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haunt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/haunt/package.nix b/pkgs/by-name/ha/haunt/package.nix
index 921e7ed49fdf..01a956b279c1 100644
--- a/pkgs/by-name/ha/haunt/package.nix
+++ b/pkgs/by-name/ha/haunt/package.nix
@@ -9,6 +9,7 @@
   guile-reader,
   makeBinaryWrapper,
   pkg-config,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
   };
 
   meta = {
