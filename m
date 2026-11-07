From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deebot-client: fix build with system libs
Date: Sat, 07 Nov 2026 05:00:09 +0000
Message-ID: <584277.patch.8126151cc324@nixpkgs.nixlore.dev>
In-Reply-To: <584277@nixpkgs.nixlore.dev>
References: <584277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584277/commits/8126151cc32439c41dd27fe1a98cac0785107aba
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/deebot-client/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deebot-client/default.nix b/pkgs/development/python-modules/deebot-client/default.nix
index 3b505ac49088..9d52dcfa548a 100644
--- a/pkgs/development/python-modules/deebot-client/default.nix
+++ b/pkgs/development/python-modules/deebot-client/default.nix
@@ -19,6 +19,7 @@
   rustPlatform,
   syrupy,
   testfixtures,
+  pkgsHostTarget,
   xz,
 }:
 
@@ -48,7 +49,10 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.maturinBuildHook
   ];
 
-  buildInputs = [ xz ];
+  buildInputs = [
+    pkgsHostTarget.zstd
+    xz
+  ];
 
   pythonRelaxDeps = [
     "cryptography"
