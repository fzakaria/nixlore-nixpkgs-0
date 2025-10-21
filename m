From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j-desktop: drop
Date: Tue, 21 Oct 2025 18:41:51 +0000
Message-ID: <454292.patch.0687a8b44e75@nixpkgs.nixlore.dev>
In-Reply-To: <454292@nixpkgs.nixlore.dev>
References: <454292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454292/commits/0687a8b44e75d333f64cf88971c884a055dc1633
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removal of unmaintained neo4j-desktop. Upgrading does work to some
extend, but neo4j-desktop is not able to create databases, which is core
functionality.

Since I do not use this anymore, removal would be best to avoid
confusion.
---
 pkgs/by-name/ne/neo4j-desktop/package.nix | 37 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/ne/neo4j-desktop/package.nix

diff --git a/pkgs/by-name/ne/neo4j-desktop/package.nix b/pkgs/by-name/ne/neo4j-desktop/package.nix
deleted file mode 100644
index 9aece1d12362..000000000000
--- a/pkgs/by-name/ne/neo4j-desktop/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  appimageTools,
-  lib,
-  fetchurl,
-}:
-let
-  pname = "neo4j-desktop";
-  version = "1.6.0";
-
-  src = fetchurl {
-    url = "https://s3-eu-west-1.amazonaws.com/dist.neo4j.org/${pname}/linux-offline/${pname}-${version}-x86_64.AppImage";
-    hash = "sha256-/ptMEU4BM5mPK4KWWRdor6N8gw3oaNgyzD0c4jI+3fI=";
-  };
-
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraPkgs = pkgs: [ pkgs.libsecret ];
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
-  '';
-
-  meta = with lib; {
-    description = "GUI front-end for Neo4j";
-    homepage = "https://neo4j.com/";
-    license = licenses.unfree;
-    maintainers = [ maintainers.bobvanderlinden ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "neo4j-desktop";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 24c58fc39df5..de5d0be3a59e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1090,6 +1090,7 @@ mapAliases {
   near-cli = throw "'near-cli' has been removed as upstream has deprecated it and archived the source code repo"; # Added 2025-11-10
   neardal = throw "neardal has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
   nekoray = lib.warnOnInstantiate "nekoray has been renamed to throne" throne; # Added 2025-11-10
+  neo4j-desktop = throw "neo4j-desktop has been removed as it was out-of-date"; # Added 2025-11-01
   neocities-cli = throw "'neocities-cli' has been renamed to/replaced by 'neocities'"; # Converted to throw 2025-10-27
   netbox_4_1 = throw "netbox 4.1 series has been removed as it was EOL"; # Added 2025-10-14
   netbsdCross = throw "'netbsdCross' has been renamed to/replaced by 'netbsd'"; # Converted to throw 2025-10-27
