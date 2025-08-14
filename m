From: "GKHWB" <kingdomg@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-tui: install desktop entry in postInstall
Date: Thu, 14 Aug 2025 14:48:17 +0000
Message-ID: <433700.patch.04c558495a0e@nixpkgs.nixlore.dev>
In-Reply-To: <433700@nixpkgs.nixlore.dev>
References: <433700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433700/commits/04c558495a0e5c2bf1c2573b025c8406c1a9fa92
X-GitHub-Login: GKHWB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-tui/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
index 0c6b659a011e..5b7840e4b4a6 100644
--- a/pkgs/by-name/je/jellyfin-tui/package.nix
+++ b/pkgs/by-name/je/jellyfin-tui/package.nix
@@ -43,6 +43,10 @@ rustPlatform.buildRustPackage rec {
   '';
   doInstallCheck = true;
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 src/extra/jellyfin-tui.desktop $out/share/applications/jellyfin-tui.desktop
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
