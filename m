From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onedrivegui: add update script
Date: Fri, 01 Aug 2025 19:24:18 +0000
Message-ID: <430198.patch.0381027a38d7@nixpkgs.nixlore.dev>
In-Reply-To: <430198@nixpkgs.nixlore.dev>
References: <430198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430198/commits/0381027a38d7d241cb140a21e518e31e7340c6c6
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
