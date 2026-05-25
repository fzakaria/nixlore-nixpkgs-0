From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent: fix crash with alternative uis
Date: Mon, 25 May 2026 13:54:09 +0000
Message-ID: <524026.patch.2a23738ef301@nixpkgs.nixlore.dev>
In-Reply-To: <524026@nixpkgs.nixlore.dev>
References: <524026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524026/commits/2a23738ef301d5f1efb1cf0827cce447865fa051
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbittorrent/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
index 85343193cf40..fbcd186b9935 100644
--- a/pkgs/by-name/qb/qbittorrent/package.nix
+++ b/pkgs/by-name/qb/qbittorrent/package.nix
@@ -17,6 +17,7 @@
   wrapGAppsHook3,
   zlib,
   nixosTests,
+  fetchpatch2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,6 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Ha2Pc08gztI9fupQMykVz5wVIyUu9dRtChxjAGSxcOQ=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # fixes crash in https://github.com/qbittorrent/qBittorrent/issues/24038
+      # only appears to surface with alternative UIs
+      name = "fix-accept-encoding.patch";
+      url = "https://github.com/qbittorrent/qBittorrent/commit/b5a44db0a956a796f84622c358f1d57087ed23d2.patch?full_index=1";
+      hash = "sha256-oU+P/syGoIVqJ+5rNEMrRBi+4JVS0bVbgRH0Zpn6FQc=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
