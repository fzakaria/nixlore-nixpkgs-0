From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] onedrivegui: add update script
Date: Mon, 13 Oct 2025 17:52:07 +0000
Message-ID: <451736.patch.4af70f3f5fd2@nixpkgs.nixlore.dev>
In-Reply-To: <451736@nixpkgs.nixlore.dev>
References: <451736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451736/commits/4af70f3f5fd266c9e3d008fb497b9cc3b9529d52
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0381027a38d7d241cb140a21e518e31e7340c6c6)
---
 pkgs/by-name/on/onedrivegui/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index e5e630c158c8..7f1538d0e154 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -8,6 +8,8 @@
   makeDesktopItem,
   makeWrapper,
   onedrive,
+
+  nix-update-script,
 }:
 
 let
@@ -100,6 +102,8 @@ python3Packages.buildPythonApplication rec {
       --add-flags $out/${python3Packages.python.sitePackages}/OneDriveGUI.py
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/bpozdena/OneDriveGUI";
     description = "Simple GUI for Linux OneDrive Client, with multi-account support";
