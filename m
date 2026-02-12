From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rp-pppoe: rename from rpPPPoE
Date: Thu, 12 Feb 2026 04:17:51 +0000
Message-ID: <489660.patch.697aa4c80cbe@nixpkgs.nixlore.dev>
In-Reply-To: <489660@nixpkgs.nixlore.dev>
References: <489660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489660/commits/697aa4c80cbe9bd5d18b19fcaac0fa859ef187a4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 nixos/tests/pppd.nix                 |  2 +-
 pkgs/by-name/rp/rp-pppoe/package.nix | 46 ++++++++++++++++++++++++++++
 pkgs/by-name/rp/rpPPPoE/package.nix  | 46 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 4 files changed, 48 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/rp/rp-pppoe/package.nix
 delete mode 100644 pkgs/by-name/rp/rpPPPoE/package.nix

diff --git a/nixos/tests/pppd.nix b/nixos/tests/pppd.nix
index 20cc03bfc7e7..346fd062fc99 100644
--- a/nixos/tests/pppd.nix
+++ b/nixos/tests/pppd.nix
@@ -27,7 +27,7 @@ in
             ];
             after = [ "network.target" ];
             serviceConfig = {
-              ExecStart = "${pkgs.rpPPPoE}/sbin/pppoe-server -F -O /etc/ppp/pppoe-server-options -q ${pkgs.ppp}/sbin/pppd -I eth1 -L 192.0.2.1 -R 192.0.2.2";
+              ExecStart = "${pkgs.rp-pppoe}/sbin/pppoe-server -F -O /etc/ppp/pppoe-server-options -q ${pkgs.ppp}/sbin/pppd -I eth1 -L 192.0.2.1 -R 192.0.2.2";
             };
             wantedBy = [ "multi-user.target" ];
           };
diff --git a/pkgs/by-name/rp/rp-pppoe/package.nix b/pkgs/by-name/rp/rp-pppoe/package.nix
new file mode 100644
index 000000000000..74aa68d07526
--- /dev/null
+++ b/pkgs/by-name/rp/rp-pppoe/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  ppp,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rp-pppoe";
+  version = "4.0";
+
+  src = fetchFromCodeberg {
+    owner = "dskoll";
+    repo = "rp-pppoe";
+    tag = finalAttrs.version;
+    hash = "sha256-2y26FVxVn8sU9/E2yJeJmbhAeOB0Go7EUPMU9H58H6U=";
+  };
+
+  buildInputs = [ ppp ];
+
+  preConfigure = ''
+    cd src
+    export PPPD=${ppp}/sbin/pppd
+  '';
+
+  configureFlags = [
+    "--enable-plugin=${ppp}/include"
+  ]
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ "rpppoe_cv_pack_bitfields=rev" ];
+
+  postConfigure = ''
+    sed -i Makefile -e 's@DESTDIR)/etc/ppp@out)/etc/ppp@'
+    sed -i Makefile -e 's@/etc/ppp/plugins@$(out)/lib@'
+    sed -i Makefile -e 's@PPPOESERVER_PPPD_OPTIONS=@&$(out)@'
+    sed -i Makefile -e '/# Directory created by rp-pppoe for kernel-mode plugin/d'
+  '';
+
+  makeFlags = [ "AR:=$(AR)" ];
+
+  meta = {
+    description = "Roaring Penguin Point-to-Point over Ethernet tool";
+    platforms = lib.platforms.linux;
+    homepage = "https://github.com/dfskoll/rp-pppoe";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ DictXiong ];
+  };
+})
diff --git a/pkgs/by-name/rp/rpPPPoE/package.nix b/pkgs/by-name/rp/rpPPPoE/package.nix
deleted file mode 100644
index 74aa68d07526..000000000000
--- a/pkgs/by-name/rp/rpPPPoE/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromCodeberg,
-  ppp,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rp-pppoe";
-  version = "4.0";
-
-  src = fetchFromCodeberg {
-    owner = "dskoll";
-    repo = "rp-pppoe";
-    tag = finalAttrs.version;
-    hash = "sha256-2y26FVxVn8sU9/E2yJeJmbhAeOB0Go7EUPMU9H58H6U=";
-  };
-
-  buildInputs = [ ppp ];
-
-  preConfigure = ''
-    cd src
-    export PPPD=${ppp}/sbin/pppd
-  '';
-
-  configureFlags = [
-    "--enable-plugin=${ppp}/include"
-  ]
-  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ "rpppoe_cv_pack_bitfields=rev" ];
-
-  postConfigure = ''
-    sed -i Makefile -e 's@DESTDIR)/etc/ppp@out)/etc/ppp@'
-    sed -i Makefile -e 's@/etc/ppp/plugins@$(out)/lib@'
-    sed -i Makefile -e 's@PPPOESERVER_PPPD_OPTIONS=@&$(out)@'
-    sed -i Makefile -e '/# Directory created by rp-pppoe for kernel-mode plugin/d'
-  '';
-
-  makeFlags = [ "AR:=$(AR)" ];
-
-  meta = {
-    description = "Roaring Penguin Point-to-Point over Ethernet tool";
-    platforms = lib.platforms.linux;
-    homepage = "https://github.com/dfskoll/rp-pppoe";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ DictXiong ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..37715987666d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1662,6 +1662,7 @@ mapAliases {
   rofi-wayland-unwrapped = throw "'rofi-wayland-unwrapped' has been merged into 'rofi-unwrapped'"; # Added 2025-09-06
   root5 = throw "root5 has been removed from nixpkgs because it's a legacy version"; # Added 2025-07-17
   rote = throw "rote has been removed due to lack of upstream maintenance"; # Added 2025-09-10
+  rpPPPoE = warnAlias "'rpPPPoE' has been renamed to 'rp-pppoe'" rp-pppoe; # Added 2026-02-12
   rquickshare-legacy = throw "The legacy version depends on insecure package libsoup2, please use the main version"; # Added 2025-10-09
   rr-unstable = throw "'rr-unstable' has been renamed to/replaced by 'rr'"; # Converted to throw 2025-10-27
   rtx = throw "'rtx' has been renamed to/replaced by 'mise'"; # Converted to throw 2025-10-27
