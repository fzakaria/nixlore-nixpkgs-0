From: "David Pesticcio" <david.pesticcio+github.com@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doublecmd: fix lua support
Date: Wed, 26 Nov 2025 12:47:28 +0000
Message-ID: <465246.patch.28d56e13dabd@nixpkgs.nixlore.dev>
In-Reply-To: <465246@nixpkgs.nixlore.dev>
References: <465246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465246/commits/28d56e13dabd123172c69fc255bbda2008fa6e6a
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doublecmd/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
index d0676d41c7c5..c63c7b213f3a 100644
--- a/pkgs/by-name/do/doublecmd/package.nix
+++ b/pkgs/by-name/do/doublecmd/package.nix
@@ -9,6 +9,7 @@
   lazarus,
   libx11,
   libsForQt5,
+  lua,
   writableTmpDirAsHomeHook,
 }:
 
@@ -61,6 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     install/linux/install.sh -I $out
 
+    cd $out/lib64/doublecmd
+
+    ln -vs ${lib.getLib lua}/lib/liblua.so.${lua.version}
+
+    ln -vs ./liblua.so.${lua.version} ./liblua.so
+    ln -vs ./liblua.so.${lua.version} ./liblua.so.${lib.versions.majorMinor lua.version}
+
     runHook postInstall
   '';
 
