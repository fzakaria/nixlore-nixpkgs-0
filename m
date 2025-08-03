From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nixos/freshrss: fix loading extensions' static content
Date: Sun, 03 Aug 2025 14:38:52 +0000
Message-ID: <430657.patch.39cce76df0a0@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657/commits/39cce76df0a08cf94f4fcf02bd970a7d55433f2e
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, the THIRDPARTY_EXTENSIONS_PATH would end up with a
double-slash in the path, which was breaking FreshRSS's is_valid_path
detection.
---
 nixos/modules/services/web-apps/freshrss.nix |  2 +-
 nixos/tests/freshrss/extensions.nix          | 20 ++++++++++++++++++--
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 1cacfdcbac95..786961827312 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -18,7 +18,7 @@ let
     DATA_PATH = cfg.dataDir;
   }
   // lib.optionalAttrs (cfg.extensions != [ ]) {
-    THIRDPARTY_EXTENSIONS_PATH = "${extension-env}/share/freshrss/";
+    THIRDPARTY_EXTENSIONS_PATH = "${extension-env}/share/freshrss";
   };
 in
 {
diff --git a/nixos/tests/freshrss/extensions.nix b/nixos/tests/freshrss/extensions.nix
index 8b0d306e6b01..d956d4fe32fb 100644
--- a/nixos/tests/freshrss/extensions.nix
+++ b/nixos/tests/freshrss/extensions.nix
@@ -8,14 +8,30 @@
         enable = true;
         baseUrl = "http://localhost";
         authType = "none";
-        extensions = [ pkgs.freshrss-extensions.youtube ];
+        extensions = [
+          pkgs.freshrss-extensions.youtube
+          pkgs.freshrss-extensions.title-wrap
+        ];
       };
     };
+  extraPythonPackages = p: [
+    p.lxml
+    p.lxml-stubs
+  ];
+  skipTypeCheck = true;
 
   testScript = ''
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_open_port(80)
-    response = machine.succeed("curl -vvv -s http://localhost:80/i/?c=extension")
+    response = machine.succeed("curl -s http://localhost:80/i/?c=extension")
     assert '<span class="ext_name disabled">YouTube Video Feed</span>' in response, "Extension not present in extensions page."
+
+    # enable Title-Wrap extension
+    from lxml import etree
+    tree = etree.HTML(response)
+    csrf = tree.xpath("/html/body/header/nav/form/input/@value")[0]
+    response = machine.succeed(f"curl --fail-with-body -s 'http://localhost:80/i/?c=extension&a=enable&e=Title-Wrap' -d '_csrf={csrf}'")
+    # verify that the Title-Wrap css is accessible.
+    machine.succeed("curl --fail-with-body -s 'http://localhost:80/ext.php?1=&f=xExtension-TitleWrap/static/title_wrap.css'")
   '';
 }
