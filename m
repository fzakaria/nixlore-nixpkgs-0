From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gg-jj: fix build by forcing zstd lib
Date: Sat, 14 Nov 2026 23:15:38 +0000
Message-ID: <588390.patch.5e12259fb410@nixpkgs.nixlore.dev>
In-Reply-To: <588390@nixpkgs.nixlore.dev>
References: <588390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588390/commits/5e12259fb410b7df47a0c251f4202bc5623680fb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/gg-jj/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
index bb5ba388c646..de95f550653e 100644
--- a/pkgs/by-name/gg/gg-jj/package.nix
+++ b/pkgs/by-name/gg/gg-jj/package.nix
@@ -4,13 +4,20 @@
   rustPlatform,
   fetchFromGitHub,
   fetchNpmDeps,
+
+  # native build inputs
   cargo-tauri,
   nodejs,
   npmHooks,
   pkg-config,
   wrapGAppsHook3,
+
+  # build-inputs
   openssl,
   webkitgtk_4_1,
+  zstd,
+
+  # check-inputs, passthru
   versionCheckHook,
   nix-update-script,
   gitMinimal,
@@ -51,6 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1
