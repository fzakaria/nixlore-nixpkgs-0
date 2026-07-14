From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent: fix build on Darwin
Date: Tue, 14 Jul 2026 01:12:45 +0000
Message-ID: <541651.patch.7126514edd4c@nixpkgs.nixlore.dev>
In-Reply-To: <541651@nixpkgs.nixlore.dev>
References: <541651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541651/commits/7126514edd4c6fbe47dbc1f760d1fe758636474c
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbittorrent/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
index 671e1d0e3d2b..d2d6710204f5 100644
--- a/pkgs/by-name/qb/qbittorrent/package.nix
+++ b/pkgs/by-name/qb/qbittorrent/package.nix
@@ -6,6 +6,7 @@
   guiSupport ? true,
   lib,
   libtorrent-rasterbar,
+  llvmPackages,
   nix-update-script,
   openssl,
   pkg-config,
@@ -35,7 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wrapGAppsHook3
     qt6.wrapQtAppsHook
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.lld ];
 
   buildInputs = [
     boost
@@ -53,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DVERBOSE_CONFIGURE=ON"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Work around ld64's libc++ hardening issue.
+    # TODO: Remove once #536365 reaches this branch.
+    "-DCMAKE_LINKER_TYPE=LLD"
+  ]
   ++ lib.optionals (!guiSupport) [
     "-DGUI=OFF"
     "-DSYSTEMD=ON"
