From: "Xaver Wenhart" <git@xavwe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibrePlugins.epubmerge: init at 3.2.0
Date: Tue, 19 Aug 2025 21:24:46 +0000
Message-ID: <435104.patch.0db38d948b2d@nixpkgs.nixlore.dev>
In-Reply-To: <435104@nixpkgs.nixlore.dev>
References: <435104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435104/commits/0db38d948b2df1d944a020777fc89cfead4177e6
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/plugins/default.nix   | 68 +++++++++++++++++++
 .../ca/calibre/plugins/epubmerge/default.nix  | 15 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/ca/calibre/plugins/default.nix
 create mode 100644 pkgs/by-name/ca/calibre/plugins/epubmerge/default.nix

diff --git a/pkgs/by-name/ca/calibre/plugins/default.nix b/pkgs/by-name/ca/calibre/plugins/default.nix
new file mode 100644
index 000000000000..5f6a846ca12b
--- /dev/null
+++ b/pkgs/by-name/ca/calibre/plugins/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  callPackage,
+  fetchurl,
+  stdenvNoCC,
+}:
+let
+  root = ./.;
+
+  mkCalibrePlugin =
+    args@{
+      pname,
+      version,
+      url ? null,
+      src ? null,
+      sha256 ? null,
+      hash ? null,
+      meta ? { },
+      installPhase ? null,
+      ...
+    }:
+    let
+      # If src is not provided, create it from url and hash/sha256
+      pluginSrc =
+        if src != null then
+          src
+        else
+          fetchurl ({ inherit url; } // (if hash != null then { inherit hash; } else { inherit sha256; }));
+    in
+    stdenvNoCC.mkDerivation (
+      args
+      // {
+        inherit pname version;
+        src = pluginSrc;
+
+        dontUnpack = true;
+
+        installPhase =
+          if installPhase != null then
+            installPhase
+          else
+            ''
+              runHook preInstall
+
+              mkdir $out
+              cp $src $out/${pname}.zip
+
+              runHook postInstall
+            '';
+
+        meta = meta // {
+          description = meta.description or "Calibre plugin";
+          platforms = meta.platforms or lib.platforms.all;
+          homepage = meta.homepage or null;
+        };
+      }
+    );
+
+  call = name: callPackage (root + "/${name}") { inherit mkCalibrePlugin; };
+in
+lib.pipe root [
+  builtins.readDir
+  (lib.filterAttrs (_: type: type == "directory"))
+  (builtins.mapAttrs (name: _: call name))
+]
+// {
+  inherit mkCalibrePlugin;
+}
diff --git a/pkgs/by-name/ca/calibre/plugins/epubmerge/default.nix b/pkgs/by-name/ca/calibre/plugins/epubmerge/default.nix
new file mode 100644
index 000000000000..7030c6f33bc2
--- /dev/null
+++ b/pkgs/by-name/ca/calibre/plugins/epubmerge/default.nix
@@ -0,0 +1,15 @@
+{ mkCalibrePlugin, lib }:
+
+mkCalibrePlugin rec {
+  pname = "epubmerge";
+  version = "3.2.0";
+  url = "https://github.com/JimmXinu/EpubMerge/releases/download/v${version}/EpubMerge.zip";
+  sha256 = "sha256-GH6JE7bnnytdOocNtSnh5ENV5cEr7vM6BRyJC8uTijU=";
+
+  meta = {
+    description = "A Calibre plugin to merge multiple EPUB files into a single volume";
+    homepage = "https://github.com/JimmXinu/EpubMerge";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ xavwe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbc504abb334..4b91db0f082e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12879,6 +12879,8 @@ with pkgs;
 
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
 
+  calibrePlugins = recurseIntoAttrs (callPackage ../by-name/ca/calibre/plugins { });
+
   libpostalWithData = callPackage ../by-name/li/libpostal/package.nix {
     withData = true;
   };
