From: "Sebastian Heiden" <sehHeiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazecor: 1.9.0 -> 1.10.0, add udevadm to sandbox, fix udev-check workaround
Date: Sun, 16 Aug 2026 20:51:23 +0000
Message-ID: <553434.patch.926b4aea05b6@nixpkgs.nixlore.dev>
In-Reply-To: <553434@nixpkgs.nixlore.dev>
References: <553434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553434/commits/926b4aea05b61ce2ba55fb96ee2e5588225d1892
X-GitHub-Login: sehHeiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazecor/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bazecor/package.nix b/pkgs/by-name/ba/bazecor/package.nix
index 9846a8ccc7da..502e8a6c1364 100644
--- a/pkgs/by-name/ba/bazecor/package.nix
+++ b/pkgs/by-name/ba/bazecor/package.nix
@@ -6,20 +6,23 @@
 }:
 let
   pname = "bazecor";
-  version = "1.9.0";
+  version = "1.10.0";
   src = appimageTools.extract {
     inherit pname version;
     src = fetchurl {
       url = "https://github.com/Dygmalab/Bazecor/releases/download/v${version}/Bazecor-${version}-x64.AppImage";
-      hash = "sha256-PSzcUirHoUJtNRSHw/53f+eGK7IgU1JnRcLuArMZJ+w=";
+      hash = "sha256-tdkuZ7YIdHetdLi5EUk9HMvW0mW0Oqsb28xseises2Q=";
     };
 
     # Workaround for https://github.com/Dygmalab/Bazecor/issues/370
+    # 1.10.0 refactored checkUdev (reads file `f`, compares to rules text `h`);
+    # with the bound-mount based FHS sandbox the udev rules file is never at the
+    # expected location, so keep the check bypassed.
     postExtract = ''
       substituteInPlace \
         $out/usr/lib/bazecor/resources/app/.webpack/main/index.js \
         --replace-fail \
-          'checkUdev=()=>{try{if(l.default.existsSync(h))return l.default.readFileSync(h,"utf-8").trim()===f.trim()}catch(e){d.default.error(e)}return!1}' \
+          'checkUdev=()=>{try{if(l.default.existsSync(f))return l.default.readFileSync(f,"utf-8").trim()===h.trim()}catch(e){d.default.error(e)}return!1}' \
           'checkUdev=()=>{return 1}'
     '';
   };
@@ -33,7 +36,13 @@ appimageTools.wrapAppImage {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  extraPkgs = pkgs: [ pkgs.glib ];
+  # udevadm must live inside the sandbox, otherwise Bazecor's device enumeration
+  # "find keyboard" fails with `spawn udevadm ENOENT` and Dygma keyboards are not
+  # detected at all.
+  extraPkgs = pkgs: [
+    pkgs.glib
+    pkgs.systemdMinimal
+  ];
 
   # Also expose the udev rules here, so it can be used as:
   #   services.udev.packages = [ pkgs.bazecor ];
