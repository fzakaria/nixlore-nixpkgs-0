From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] drawterm: fix darwin build
Date: Sat, 11 Jul 2026 06:00:13 +0000
Message-ID: <540634.patch.860dd86e5004@nixpkgs.nixlore.dev>
In-Reply-To: <540634@nixpkgs.nixlore.dev>
References: <540634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540634/commits/860dd86e500447ba78b062c4380776049891f4e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index f99a563dbf95..01c116e2c943 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -14,6 +14,7 @@
   wayland-protocols,
   libxkbcommon,
   libdecor,
+  llvmPackages,
   pulseaudio,
   nixosTests,
   withWayland ? false,
@@ -38,6 +39,9 @@ stdenv.mkDerivation {
     installShellFiles
     makeWrapper
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    llvmPackages.lld
+  ]
   ++ lib.optionals withWayland [
     pkg-config
     wayland-scanner
@@ -56,6 +60,7 @@ stdenv.mkDerivation {
       libxt
     ];
 
+  env.NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isDarwin "-fuse-ld=lld";
   makeFlags =
     lib.optional withWayland "CONF=linux"
     ++ lib.optional (!(withWayland || stdenv.hostPlatform.isDarwin)) "CONF=unix"
