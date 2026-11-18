From: "Ilia Maslakov" <il.smind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bluerig: fix runtime library lookup
Date: Wed, 18 Nov 2026 18:37:02 +0000
Message-ID: <590022.patch.32f8a709ff99@nixpkgs.nixlore.dev>
In-Reply-To: <590022@nixpkgs.nixlore.dev>
References: <590022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590022/commits/32f8a709ff99a29387764e26c277c6029c253969
X-GitHub-Login: ilia-maslakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ilia Maslakov <il.smind@gmail.com>
---
 pkgs/by-name/bl/bluerig/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/bl/bluerig/package.nix b/pkgs/by-name/bl/bluerig/package.nix
index 3b5e5aeed9ae..ab2be98db1ae 100644
--- a/pkgs/by-name/bl/bluerig/package.nix
+++ b/pkgs/by-name/bl/bluerig/package.nix
@@ -11,6 +11,8 @@
   slang,
   gpm,
   lua5_4,
+  libpq,
+  aspell,
   check,
   versionCheckHook,
   nix-update-script,
@@ -27,6 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  # These libraries are loaded with g_module_open rather than linked.
+  postPatch = ''
+    substituteInPlace src/plugins/query/query-pq.c \
+      --replace-fail '"libpq.so.5"' '"${lib.getLib libpq}/lib/libpq${stdenv.hostPlatform.extensions.sharedLibrary}"'
+    substituteInPlace src/plugins/spell/spell.c \
+      --replace-fail '"libaspell"' '"${lib.getLib aspell}/lib/libaspell${stdenv.hostPlatform.extensions.sharedLibrary}"'
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -48,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "screen" "slang")
     (lib.mesonEnable "gpm" stdenv.hostPlatform.isLinux)
     (lib.mesonEnable "lua" true)
+    (lib.mesonEnable "spell" true)
     (lib.mesonEnable "nls" true)
     (lib.mesonEnable "x11" false)
     (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
