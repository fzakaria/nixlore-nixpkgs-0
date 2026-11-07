From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosec: fix build with sys libs
Date: Sat, 07 Nov 2026 22:47:35 +0000
Message-ID: <584730.patch.5e1ab45c6522@nixpkgs.nixlore.dev>
In-Reply-To: <584730@nixpkgs.nixlore.dev>
References: <584730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584730/commits/5e1ab45c6522e12e26a5707a435b49c074a0d61b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ro/rosec/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ro/rosec/package.nix b/pkgs/by-name/ro/rosec/package.nix
index 745f65b10615..2179c28a284e 100644
--- a/pkgs/by-name/ro/rosec/package.nix
+++ b/pkgs/by-name/ro/rosec/package.nix
@@ -7,8 +7,10 @@
   symlinkJoin,
   pam,
   dbus,
+  pkg-config,
   wayland,
   libxkbcommon,
+  zstd,
   nixosTests,
   nix-update-script,
   provider ? [ ],
@@ -53,6 +55,7 @@ symlinkJoin (
       nativeBuildInputs = [
         autoPatchelfHook
         dbus
+        pkg-config
       ];
 
       runtimeDependencies = [
@@ -62,6 +65,7 @@ symlinkJoin (
 
       buildInputs = [
         stdenv.cc.cc.lib
+        zstd
       ];
 
       preCheck = ''
