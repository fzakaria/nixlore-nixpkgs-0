From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] appstream: fix darwin build
Date: Sat, 21 Nov 2026 00:04:03 +0000
Message-ID: <591085.patch.d925bd54031e@nixpkgs.nixlore.dev>
In-Reply-To: <591085@nixpkgs.nixlore.dev>
References: <591085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591085/commits/d925bd54031eb38ad3c1065e98b2476f1b3219a2
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/appstream/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index 75759d9a82f2..cda9eb160161 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -100,9 +100,12 @@ stdenv.mkDerivation (finalAttrs: {
     libxmlb
     libfyaml
     curl
+    bash-completion
+  ]
+  # only used by appstream-compose
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     cairo
     pango
-    bash-completion
     vips
     wayland
   ]
@@ -112,7 +115,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     (lib.mesonBool "apidocs" false)
-    (lib.mesonBool "compose" true)
+    # uses Linux-specific APIs
+    (lib.mesonBool "compose" stdenv.hostPlatform.isLinux)
     (lib.mesonBool "docs" false)
     (lib.mesonBool "gir" withIntrospection)
     (lib.mesonBool "systemd" withSystemd)
