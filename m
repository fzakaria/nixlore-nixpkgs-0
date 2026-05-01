From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] netbox: add passthru.plugins
Date: Fri, 01 May 2026 14:49:25 +0000
Message-ID: <515498.patch.b6d8e841f9e7@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/b6d8e841f9e72986722ca02ef525872b9999f1ae
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix        | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
index 9df6802b9991..4f8ffa396e77 100644
--- a/pkgs/by-name/ne/netbox_4_5/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/package.nix
@@ -122,6 +122,15 @@ py.pkgs.buildPythonApplication rec {
       inherit (nixosTests) netbox-upgrade;
     };
     updateScript = nix-update-script { };
+    plugins = lib.recurseIntoAttrs (
+      lib.makeExtensible (
+        self:
+        lib.packagesFromDirectoryRecursive {
+          inherit (py.pkgs) callPackage;
+          directory = ./plugins;
+        }
+      )
+    );
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5e551257992..ad12b336ec31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2864,6 +2864,8 @@ with pkgs;
   # Not in aliases because it wouldn't get picked up by callPackage
   netbox = netbox_4_5;
 
+  netboxPlugins = recurseIntoAttrs netbox.plugins;
+
   netcap-nodpi = callPackage ../by-name/ne/netcap/package.nix {
     withDpi = false;
   };
