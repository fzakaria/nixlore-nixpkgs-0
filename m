From: "Lyna" <git@blooym.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloomrpc: drop
Date: Sat, 12 Sep 2026 16:16:29 +0000
Message-ID: <562633.patch.a0c9d8a184b8@nixpkgs.nixlore.dev>
In-Reply-To: <562633@nixpkgs.nixlore.dev>
References: <562633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562633/commits/a0c9d8a184b83ee34e559075b5782312ff7d8eab
X-GitHub-Login: Blooym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloomrpc/package.nix | 47 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/bl/bloomrpc/package.nix

diff --git a/pkgs/by-name/bl/bloomrpc/package.nix b/pkgs/by-name/bl/bloomrpc/package.nix
deleted file mode 100644
index 40b35cd31902..000000000000
--- a/pkgs/by-name/bl/bloomrpc/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  fetchurl,
-  appimageTools,
-}:
-
-let
-  pname = "bloomrpc";
-  version = "1.5.3";
-
-  src = fetchurl {
-    url = "https://github.com/uw-labs/${pname}/releases/download/${version}/BloomRPC-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
-    hash = "sha512-PebdYDpcplPN5y3mRu1mG6CXenYfYvBXNLgIGEr7ZgKnR5pIaOfJNORSNYSdagdGDb/B1sxuKfX4+4f2cqgb6Q==";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname src version;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname src version;
-
-  profile = ''
-    export LC_ALL=C.UTF-8
-  '';
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/${pname}.png \
-      $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  meta = {
-    description = "GUI Client for GRPC Services";
-    longDescription = ''
-      Inspired by Postman and GraphQL Playground BloomRPC aims to provide the simplest
-      and most efficient developer experience for exploring and querying your GRPC services.
-    '';
-    homepage = "https://github.com/uw-labs/bloomrpc";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ zoedsoupe ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 19b65f801709..7aa3d26deac4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -404,6 +404,7 @@ mapAliases {
   blender-with-packages = throw "blender-with-packages is deprecated in in favor of blender.withPackages, e.g. `blender.withPackages(ps: [ ps.foobar ])`"; # Converted to throw 2025-10-26
   blockbench-electron = throw "'blockbench-electron' has been renamed to/replaced by 'blockbench'"; # Converted to throw 2025-10-27
   bloomeetunes = throw "bloomeetunes is unmaintained and has been removed"; # Added 2025-08-26
+  bloomrpc = throw "'bloomrpc' has been removed due to being archived upstream."; # Added 2026-08-12
   blueberry = throw "'blueberry' has been removed as it is unmaintained upstream. Consider using blueman instead"; # Added 2026-03-09
   bmap-tools = throw "'bmap-tools' has been renamed to/replaced by 'bmaptool'"; # Converted to throw 2025-10-27
   bob = throw "'bob' has been removed as it is unmaintained upstream and has vulnerable dependencies."; # Added 2025-12-29
