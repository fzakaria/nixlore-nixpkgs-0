From: "Patrick Todd" <pattod2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gimp3-with-plugins.gimp-xsanecli: init at d4fa7e8afc
Date: Wed, 13 Aug 2025 15:53:45 +0000
Message-ID: <433427.patch.50295446619f@nixpkgs.nixlore.dev>
In-Reply-To: <433427@nixpkgs.nixlore.dev>
References: <433427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433427/commits/50295446619f90d550d7e55e22dc29e7fb415955
X-GitHub-Login: HeartBurzum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/gimp/plugins/default.nix         | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 80944bfe21f8..f373f4a3cb31 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -215,6 +215,28 @@ lib.makeScope pkgs.newScope (
       };
     };
 
+    gimp-xsanecli = pluginDerivation rec {
+      pname = "gimp-xsanecli";
+      version = "d4fa7e8afc";
+
+      src = builtins.fetchTarball {
+        url = "https://yingtongli.me/git/gimp-xsanecli/archive/d4fa7e8afcc5a86e00263d4d71e2279cf295ec02.tar.gz";
+        sha256 = "sha256:0zjslf63vhs1yl8qpc9103ifb11flpdh9cnn5nm8d5rnkgkjrj4j";
+      };
+
+      installPhase = ''
+        mkdir -p $out/${gimp.targetPluginDir}/${pname};
+        cp ${src}/* $out/${gimp.targetPluginDir}/${pname};
+      '';
+
+      meta = with lib; {
+        broken = gimp.majorVersion != "3.0";
+        description = "XSane scanner plugin for GIMP";
+        homepage = "https://yingtongli.me/git/gimp-xsanecli";
+        license = with licenses; [ gpl3Plus ];
+      };
+    };
+
     resynthesizer = pluginDerivation rec {
       /*
         menu:
