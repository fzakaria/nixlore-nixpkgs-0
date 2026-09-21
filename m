From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.qtile: rename desktop file to match session
Date: Mon, 21 Sep 2026 16:49:07 +0000
Message-ID: <565603.patch.5057d2c47e6f@nixpkgs.nixlore.dev>
In-Reply-To: <565603@nixpkgs.nixlore.dev>
References: <565603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565603/commits/5057d2c47e6f040739621ec093d43a7055bed07b
X-GitHub-Login: lavecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ebc2966aefc7e102cd6f87bd6ec2f5a7ba93de3)
---
 pkgs/development/python-modules/qtile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 5e9b88b8b5fb..c51c2c0f5559 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -209,8 +209,8 @@ buildPythonPackage (finalAttrs: {
   };
 
   postInstall = ''
-    install resources/qtile.desktop -Dt $out/share/xsessions
-    install resources/qtile-wayland.desktop -Dt $out/share/wayland-sessions
+    install -Dm644 resources/qtile-generic.desktop $out/share/xsessions/qtile.desktop
+    install -Dm644 resources/qtile-generic.desktop $out/share/wayland-sessions/qtile.desktop
   '';
 
   meta = {
