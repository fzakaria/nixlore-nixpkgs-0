From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <647437+gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] progress-tracker: fix build due to missing include
Date: Sat, 14 Nov 2026 12:53:04 +0000
Message-ID: <588157.patch.1ea831dd7938@nixpkgs.nixlore.dev>
In-Reply-To: <588157@nixpkgs.nixlore.dev>
References: <588157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588157/commits/1ea831dd7938209dbc84a471bc6eb67c6b0c5cd4
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/progress-tracker/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/pr/progress-tracker/package.nix b/pkgs/by-name/pr/progress-tracker/package.nix
index 678b256867cd..e7209e495c46 100644
--- a/pkgs/by-name/pr/progress-tracker/package.nix
+++ b/pkgs/by-name/pr/progress-tracker/package.nix
@@ -3,6 +3,7 @@
   catch2_3,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   gtkmm4,
   libadwaita,
   libuuid,
@@ -24,6 +25,17 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # TODO: Drop that whenever a new version > 1.7.3 comes out.
+    # Here we include this fix from the main branch.
+    (fetchpatch {
+      name = "include-mutex.patch";
+      url = "https://github.com/smolBlackCat/progress-tracker/commit/ca9493895dcf5b369f7852ee7ee647295bd4f442.patch";
+      includes = [ "src/core/*" ];
+      hash = "sha256-f3F4eggQRPc37i+J8yDY97xUrtwqHVehiP2QUi0kCe8=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
