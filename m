From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/53] wcc: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:40 +0000
Message-ID: <598188.patch.76f415271f37@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/76f415271f37af5ccd47de1f416c5bf2ddd3d178
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not ship a Cargo.lock, so the vendored one has to be
regenerated on every update. Plain nix-update would try to copy a
lockfile from the source and fail.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/wc/wcc/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
index 7f81b18f57a0..3e86df9d1790 100644
--- a/pkgs/by-name/wc/wcc/package.nix
+++ b/pkgs/by-name/wc/wcc/package.nix
@@ -11,6 +11,7 @@
   libiberty,
   readline,
   versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -91,6 +92,14 @@ stdenv.mkDerivation (finalAttrs: {
     versionCheckHook
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--generate-lockfile"
+      "--lockfile-metadata-path"
+      "src/wsh/librustdemangle"
+    ];
+  };
+
   meta = {
     homepage = "https://github.com/endrazine/wcc";
     description = "Witchcraft compiler collection: tools to convert and script ELF files";
