From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/52] mate-panel-with-applets: fix inputs
Date: Sun, 08 Feb 2026 21:25:34 +0000
Message-ID: <488488.patch.6222a5e31c6b@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/6222a5e31c6b25ad8dec54ef2662688e2a2ac2a3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-panel-with-applets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mate-panel-with-applets/package.nix b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
index b63e6d7a886b..ba0ee5298705 100644
--- a/pkgs/by-name/ma/mate-panel-with-applets/package.nix
+++ b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
@@ -6,13 +6,13 @@
   lndir,
   marco,
   mate-panel,
-  panelApplets,
+  mate,
   applets ? [ ],
   useDefaultApplets ? true,
 }:
 
 let
-  selectedApplets = applets ++ (lib.optionals useDefaultApplets panelApplets);
+  selectedApplets = applets ++ (lib.optionals useDefaultApplets mate.panelApplets);
 in
 stdenv.mkDerivation {
   pname = "${mate-panel.pname}-with-applets";
