From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] game-music-emu: apply patch for CVE-2026-111152
Date: Fri, 23 Oct 2026 07:05:48 +0000
Message-ID: <577690.patch.4bc3c38f5074@nixpkgs.nixlore.dev>
In-Reply-To: <577690@nixpkgs.nixlore.dev>
References: <577690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577690/commits/4bc3c38f5074ee26a4e80282242ddb98ade972cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream commit ae10a8f05479e3c8f80429e7a59759fed06f8c13,
which fixes a heap out-of-bounds read in the AY loader.

Fixes #575908

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit f9a8c4aea6b1233614352a05f907137299959ddb)
---
 pkgs/by-name/ga/game-music-emu/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
index 54eee2b237f9..adb57d6808cb 100644
--- a/pkgs/by-name/ga/game-music-emu/package.nix
+++ b/pkgs/by-name/ga/game-music-emu/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   removeReferencesTo,
   zlib,
@@ -17,6 +18,15 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash = "sha256-qGNWFFUUjv2R5e/nQrriAyDJCARISqNB8e5/1zEJ3fk=";
   };
+
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-111152.patch";
+      url = "https://github.com/libgme/game-music-emu/commit/ae10a8f05479e3c8f80429e7a59759fed06f8c13.patch";
+      hash = "sha256-/cOKzqhUrKMXcwxRKwdUf7wthrfYkiHy/IQGy9lK0ZM=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     removeReferencesTo
