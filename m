From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gofu: unstable-2023-04-25 -> 2026.2
Date: Tue, 16 Jun 2026 16:55:24 +0000
Message-ID: <532377.patch.2d846cb42afa@nixpkgs.nixlore.dev>
In-Reply-To: <532377@nixpkgs.nixlore.dev>
References: <532377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532377/commits/2d846cb42afa49cfd11ccffab96fd5055ee538fa
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gofu/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/gofu/package.nix b/pkgs/by-name/go/gofu/package.nix
index 1b95bd33f4c0..3f709205e055 100644
--- a/pkgs/by-name/go/gofu/package.nix
+++ b/pkgs/by-name/go/gofu/package.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "gofu";
-  version = "unstable-2023-04-25";
+  version = "2026.2";
 
   src = fetchFromGitHub {
     owner = "majewsky";
     repo = "gofu";
-    rev = "f308ca92d1631e579fbfe3b3da13c93709dc18a2";
-    hash = "sha256-8c/Z+44gX7diAhXq8sHOqISoGhYdFA7VUYn7eNMCYxY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4ssDfWsV1/3iQ7beR+kyqsN+rMe6cxda4OB6f8KkWVY=";
   };
 
   vendorHash = null;
@@ -30,4 +30,4 @@ buildGoModule {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
-}
+})
