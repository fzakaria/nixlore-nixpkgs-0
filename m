From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bilibili-tui: add update script
Date: Mon, 12 Jan 2026 17:01:13 +0000
Message-ID: <479422.patch.87263f34a8c3@nixpkgs.nixlore.dev>
In-Reply-To: <479422@nixpkgs.nixlore.dev>
References: <479422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479422/commits/87263f34a8c3978b12e9c74e9ad9800209af425c
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili-tui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bi/bilibili-tui/package.nix b/pkgs/by-name/bi/bilibili-tui/package.nix
index 053bd78bf1ff..c582a809336d 100644
--- a/pkgs/by-name/bi/bilibili-tui/package.nix
+++ b/pkgs/by-name/bi/bilibili-tui/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
   stdenv,
   pkg-config,
   makeWrapper,
@@ -41,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       }
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Terminal user interface (TUI) client for Bilibili";
     homepage = "https://maredevi.moe/projects/bilibili-tui/";
