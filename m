From: "Manuel Stahl" <thymythos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/xwiki: add offline bootstrap XIP support
Date: Wed, 18 Feb 2026 23:32:42 +0000
Message-ID: <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
In-Reply-To: <491912@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912/commits/3d9fc9ab0f2423d825a339bc98f5a21afa1615b6
X-GitHub-Login: ThyMYthOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/xwiki.nix    | 31 +++++++++++++++++
 pkgs/by-name/xw/xwiki-flavor-xip/package.nix | 36 ++++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/xw/xwiki-flavor-xip/package.nix

diff --git a/nixos/modules/services/web-apps/xwiki.nix b/nixos/modules/services/web-apps/xwiki.nix
index 2b69784503fd..38d2156f0d40 100644
--- a/nixos/modules/services/web-apps/xwiki.nix
+++ b/nixos/modules/services/web-apps/xwiki.nix
@@ -137,6 +137,12 @@ in
       '';
     };
 
+    bootstrapXip = {
+      enable = lib.mkEnableOption "offline XIP bootstrap package for the XWiki Distribution Wizard";
+
+      package = lib.mkPackageOption pkgs "xwiki-flavor-xip" { };
+    };
+
     database = {
       type = lib.mkOption {
         type = lib.types.enum [
@@ -310,6 +316,27 @@ in
       };
     };
 
+    systemd.services.xwiki-install-bootstrap-xip =
+      lib.mkIf (cfg.enableWebserver && cfg.bootstrapXip.enable)
+        {
+          description = "Install XWiki bootstrap XIP package";
+          wantedBy = [ "multi-user.target" ];
+          before = [ "tomcat.service" ];
+          serviceConfig = {
+            Type = "oneshot";
+            User = config.services.tomcat.user;
+            Group = config.services.tomcat.group;
+          };
+          script = ''
+            set -euo pipefail
+            repository_dir="${cfg.stateDir}/extension/repository"
+            xip_file="$(find ${cfg.bootstrapXip.package} -maxdepth 1 -type f -name '*.xip' | head -n 1)"
+
+            mkdir -p "$repository_dir"
+            ${pkgs.unzip}/bin/unzip -oq "$xip_file" -d "$repository_dir"
+          '';
+        };
+
     services.mysql = lib.mkIf createMariaDB {
       enable = true;
       package = lib.mkDefault pkgs.mariadb;
@@ -492,6 +519,10 @@ in
           fi
         '';
       })
+      (lib.mkIf (cfg.enableWebserver && cfg.bootstrapXip.enable) {
+        after = [ "xwiki-install-bootstrap-xip.service" ];
+        requires = [ "xwiki-install-bootstrap-xip.service" ];
+      })
     ];
 
     warnings =
diff --git a/pkgs/by-name/xw/xwiki-flavor-xip/package.nix b/pkgs/by-name/xw/xwiki-flavor-xip/package.nix
new file mode 100644
index 000000000000..3489e024d174
--- /dev/null
+++ b/pkgs/by-name/xw/xwiki-flavor-xip/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "xwiki-platform-distribution-flavor-xip";
+  version = "18.0.1";
+
+  src = fetchurl {
+    url = "https://maven.xwiki.org/releases/org/xwiki/platform/xwiki-platform-distribution-flavor-xip/${finalAttrs.version}/xwiki-platform-distribution-flavor-xip-${finalAttrs.version}.xip";
+    hash = "sha256-tF4TZIxrh5ywqSZ4T1+WfaqmbSFW47wzfnyDaz7Zp+U=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp ${finalAttrs.src} "$out"/xwiki-platform-distribution-flavor-xip-${finalAttrs.version}.xip
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.xwiki.org/";
+    license = lib.licenses.lgpl21Plus;
+    description = "XWiki flavor distribution package for offline installation";
+    changelog = "https://www.xwiki.org/xwiki/bin/view/ReleaseNotes/Data/XWiki/${finalAttrs.version}/";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = with lib.maintainers; [
+      ThyMYthOS
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
