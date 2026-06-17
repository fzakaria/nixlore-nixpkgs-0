From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] rhine: use unstable
Date: Wed, 17 Jun 2026 00:46:38 +0000
Message-ID: <532513.patch.84aa0a490579@nixpkgs.nixlore.dev>
In-Reply-To: <532513@nixpkgs.nixlore.dev>
References: <532513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532513/commits/84aa0a4905792e025b7ea58ff5510be2e7a43fbe
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhine/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
index 5f89e4861755..22fb6c290f2d 100644
--- a/pkgs/by-name/rh/rhine/package.nix
+++ b/pkgs/by-name/rh/rhine/package.nix
@@ -50,7 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
     "${finalAttrs.deps}"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "unstable"
+    ];
+  };
 
   meta = {
     description = "Window manager for river supporting multiple layouts and awesome animations";
