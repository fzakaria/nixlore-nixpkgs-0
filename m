From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rubberband: don't build jni on i686
Date: Wed, 04 Nov 2026 09:25:31 +0000
Message-ID: <583118.patch.25650757d258@nixpkgs.nixlore.dev>
In-Reply-To: <583118@nixpkgs.nixlore.dev>
References: <583118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583118/commits/25650757d258d023ba9bac20b76e2292e26ff8ca
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubberband/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index bce434dbd3a8..8ad870d011c4 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     meson
     ninja
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isx86_32) [
     jdk_headless
   ];
 
@@ -54,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    (lib.mesonEnable "jni" true)
+    (lib.mesonEnable "jni" (!stdenv.hostPlatform.isx86_32))
     (lib.mesonEnable "ladspa" true)
     (lib.mesonEnable "lv2" true)
     (lib.mesonEnable "vamp" true)
