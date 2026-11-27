From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] appstream: fix darwin build
Date: Fri, 27 Nov 2026 15:11:16 +0000
Message-ID: <594220.patch.58a2a0b074c9@nixpkgs.nixlore.dev>
In-Reply-To: <594220@nixpkgs.nixlore.dev>
References: <594220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594220/commits/58a2a0b074c91f65d7ebcf237441bba920ff2fc6
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d925bd54031eb38ad3c1065e98b2476f1b3219a2)
---
 pkgs/development/libraries/appstream/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index 8b9e53a605e1..9cc3d3f2b040 100644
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
