From: "Gin Sanches" <comgsanches@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ovito: add gappsWrapperArgs to qtWrapperArgs
Date: Mon, 06 Apr 2026 21:23:00 +0000
Message-ID: <507382.patch.1e50738ad314@nixpkgs.nixlore.dev>
In-Reply-To: <507382@nixpkgs.nixlore.dev>
References: <507382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507382/commits/1e50738ad31484af01cf19167ff713898477312d
X-GitHub-Login: ginsanches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovito/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ov/ovito/package.nix b/pkgs/by-name/ov/ovito/package.nix
index 601a1b90ce0b..1c210c7ac243 100644
--- a/pkgs/by-name/ov/ovito/package.nix
+++ b/pkgs/by-name/ov/ovito/package.nix
@@ -64,6 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtwayland
   ];
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   # manually create a desktop file
   desktopItems = [
     (makeDesktopItem {
