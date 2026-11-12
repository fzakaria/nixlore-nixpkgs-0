From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ministream: fix cross compilation
Date: Thu, 12 Nov 2026 20:29:23 +0000
Message-ID: <587362.patch.b3a45f98f3dd@nixpkgs.nixlore.dev>
In-Reply-To: <587362@nixpkgs.nixlore.dev>
References: <587362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587362/commits/b3a45f98f3ddf4fe9f2c2246aad59371bd40528a
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/ministream/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mi/ministream/package.nix b/pkgs/by-name/mi/ministream/package.nix
index 51e50bd5a934..b599d0d7647a 100644
--- a/pkgs/by-name/mi/ministream/package.nix
+++ b/pkgs/by-name/mi/ministream/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   fetchurl,
   meson,
+  mesonEmulatorHook,
   ninja,
   pkg-config,
   glib,
@@ -34,6 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withIntrospection [
     gobject-introspection
+  ]
+  ++ lib.optionals (withIntrospection && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
   ];
 
   buildInputs = [
