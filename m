From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] praat: quick fix for CVE-2026-110698
Date: Fri, 16 Oct 2026 02:10:10 +0000
Message-ID: <574675.patch.703eb616f135@nixpkgs.nixlore.dev>
In-Reply-To: <574675@nixpkgs.nixlore.dev>
References: <574675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574675/commits/703eb616f135dbeaeb23afd466adff8aba3d97fa
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/praat/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/pr/praat/package.nix b/pkgs/by-name/pr/praat/package.nix
index 39c29dbe6b98..9b4c55adc38a 100644
--- a/pkgs/by-name/pr/praat/package.nix
+++ b/pkgs/by-name/pr/praat/package.nix
@@ -8,6 +8,7 @@
   stdenv,
   wrapGAppsHook3,
   libjack2,
+  fetchpatch2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,6 +22,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LDE3xmZVjO/AuInLpH853tMit39MRKjtrtWLBNNm7qQ=";
   };
 
+  # quick fix for now, better fix coming soon
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2026-110698.patch";
+      url = "https://github.com/praat/praat.github.io/commit/a910d21a2705ef4cd16d91f29cdc8da1ab1a7221.patch?full_index=1";
+      hash = "sha256-JWpjTq2nJnlutD6pmb0OD38CslkUB7Wxm6NcJyZWwXE=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
