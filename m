From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: replace systemd dependency with systemdLibs
Date: Wed, 19 Aug 2026 20:35:15 +0000
Message-ID: <554463.patch.5eeffb048cf9@nixpkgs.nixlore.dev>
In-Reply-To: <554463@nixpkgs.nixlore.dev>
References: <554463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554463/commits/5eeffb048cf94c7418c3d4d36055cd770deeb289
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openldap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index df6e76264902..0b005cc40383 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -9,12 +9,12 @@
   libsodium,
   libtool,
   openssl,
-  systemdMinimal,
+  systemdLibs,
   libxcrypt,
 
   # options
   withModules ? !stdenv.hostPlatform.isStatic,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 
   # passthru
   nixosTests,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsodium
   ]
   ++ lib.optionals withSystemd [
-    systemdMinimal
+    systemdLibs
   ];
 
   preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
