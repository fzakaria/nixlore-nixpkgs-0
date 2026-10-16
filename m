From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox: disable nixpkgs-update for wrapper
Date: Fri, 16 Oct 2026 03:16:36 +0000
Message-ID: <574687.patch.5f6c687f539c@nixpkgs.nixlore.dev>
In-Reply-To: <574687@nixpkgs.nixlore.dev>
References: <574687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574687/commits/5f6c687f539c7c13fad1ea438a6bc7c4d86685ac
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bumps are done on -unwrapped.
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 531a99487c85..96688f3d6c90 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -1,3 +1,4 @@
+# nixpkgs-update: no auto update
 {
   stdenv,
   lib,
@@ -228,6 +229,9 @@ let
       strictDeps = true;
       inherit pname version;
 
+      # Keep update tools from treating the wrapper as the source package.
+      pos = __curPos;
+
       desktopItem = makeDesktopItem (
         {
           name = launcherName;
