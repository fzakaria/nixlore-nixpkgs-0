From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionshare-gui: update patch
Date: Wed, 28 Oct 2026 11:48:11 +0000
Message-ID: <580017.patch.887c0c416926@nixpkgs.nixlore.dev>
In-Reply-To: <580017@nixpkgs.nixlore.dev>
References: <580017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580017/commits/887c0c4169262ae42957f116518cf03114a6842f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onionshare-gui/fix-paths-gui.patch | 12 ++++++++++--
 pkgs/by-name/on/onionshare-gui/package.nix         |  2 ++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onionshare-gui/fix-paths-gui.patch b/pkgs/by-name/on/onionshare-gui/fix-paths-gui.patch
index 63bc3f68d3b1..e5d878d6fa6d 100644
--- a/pkgs/by-name/on/onionshare-gui/fix-paths-gui.patch
+++ b/pkgs/by-name/on/onionshare-gui/fix-paths-gui.patch
@@ -1,7 +1,9 @@
+diff --git a/desktop/onionshare/gui_common.py b/desktop/onionshare/gui_common.py
+index 1425fa17..09de5069 100644
 --- a/onionshare/gui_common.py
 +++ b/onionshare/gui_common.py
-@@ -482,52 +482,12 @@ class GuiCommon:
-         }
+@@ -549,57 +549,13 @@ class GuiCommon:
+         return "\n".join(lines)
  
      def get_tor_paths(self):
 -        if self.common.platform == "Linux":
@@ -16,6 +18,7 @@
 -                obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy")
 -                snowflake_file_path = os.path.join(base_path, "snowflake-client")
 -                meek_client_file_path = os.path.join(base_path, "meek-client")
+-                webtunnel_file_path = os.path.join(base_path, "webtunnel-client")
 -            else:
 -                # Fallback to looking in the path
 -                self.common.log("GuiCommon", "get_tor_paths", "using paths from PATH")
@@ -23,6 +26,7 @@
 -                obfs4proxy_file_path = shutil.which("obfs4proxy")
 -                snowflake_file_path = shutil.which("snowflake-client")
 -                meek_client_file_path = shutil.which("meek-client")
+-                webtunnel_file_path = shutil.which("webtunnel-client")
 -                prefix = os.path.dirname(os.path.dirname(tor_path))
 -                tor_geo_ip_file_path = os.path.join(prefix, "share/tor/geoip")
 -                tor_geo_ipv6_file_path = os.path.join(prefix, "share/tor/geoip6")
@@ -33,6 +37,7 @@
 -            obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy.exe")
 -            snowflake_file_path = os.path.join(base_path, "snowflake-client.exe")
 -            meek_client_file_path = os.path.join(base_path, "meek-client.exe")
+-            webtunnel_file_path = os.path.join(base_path, "webtunnel-client.exe")
 -            tor_geo_ip_file_path = os.path.join(base_path, "geoip")
 -            tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
 -        elif self.common.platform == "Darwin":
@@ -41,6 +46,7 @@
 -            obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy")
 -            snowflake_file_path = os.path.join(base_path, "snowflake-client")
 -            meek_client_file_path = os.path.join(base_path, "meek-client")
+-            webtunnel_file_path = os.path.join(base_path, "webtunnel-client")
 -            tor_geo_ip_file_path = os.path.join(base_path, "geoip")
 -            tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
 -        elif self.common.platform == "BSD":
@@ -50,12 +56,14 @@
 -            obfs4proxy_file_path = "/usr/local/bin/obfs4proxy"
 -            meek_client_file_path = "/usr/local/bin/meek-client"
 -            snowflake_file_path = "/usr/local/bin/snowflake-client"
+-            webtunnel_file_path = "/usr/local/bin/webtunnel-client"
 +        tor_path = "@tor@/bin/tor"
 +        tor_geo_ip_file_path = "@geoip@/share/tor/geoip"
 +        tor_geo_ipv6_file_path = "@geoip@/share/tor/geoip6"
 +        obfs4proxy_file_path = "@obfs4@/bin/obfs4proxy"
 +        meek_client_file_path = "@meek@/bin/meek-client"
 +        snowflake_file_path = "@snowflake@/bin/snowflake-client"
++        webtunnel_file_path = "@webtunnel@/bin/webtunnel-client"
  
          return (
              tor_path,
diff --git a/pkgs/by-name/on/onionshare-gui/package.nix b/pkgs/by-name/on/onionshare-gui/package.nix
index 4f463fc9bc85..5613185ef0df 100644
--- a/pkgs/by-name/on/onionshare-gui/package.nix
+++ b/pkgs/by-name/on/onionshare-gui/package.nix
@@ -6,6 +6,7 @@
   obfs4,
   snowflake,
   tor,
+  webtunnel,
   qt5,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -28,6 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         obfs4
         snowflake
         tor
+        webtunnel
         ;
       inherit (tor) geoip;
     })
