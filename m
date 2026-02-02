From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] idescriptor: add passthru updateScript and goModules
Date: Mon, 02 Feb 2026 20:14:52 +0000
Message-ID: <486370.patch.d28d16efbc53@nixpkgs.nixlore.dev>
In-Reply-To: <486370@nixpkgs.nixlore.dev>
References: <486370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486370/commits/d28d16efbc533dc28e68d48db50c5701bb2240c8
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idescriptor/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/id/idescriptor/package.nix b/pkgs/by-name/id/idescriptor/package.nix
index 43472b1e0afd..38d27f617e2c 100644
--- a/pkgs/by-name/id/idescriptor/package.nix
+++ b/pkgs/by-name/id/idescriptor/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildGoModule,
+  nix-update-script,
   copyDesktopItems,
   makeDesktopItem,
   cmake,
@@ -115,6 +116,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+
+    goModules = finalAttrs.ipatool-go-modules;
+  };
+
   meta = {
     homepage = "https://github.com/iDescriptor/iDescriptor";
     changelog = "https://github.com/iDescriptor/iDescriptor/releases/tag/v${finalAttrs.version}";
