From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionshare: 2.6.5 -> 2.7
Date: Tue, 27 Oct 2026 00:37:27 +0000
Message-ID: <579461.patch.50355fc3dd3b@nixpkgs.nixlore.dev>
In-Reply-To: <579461@nixpkgs.nixlore.dev>
References: <579461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579461/commits/50355fc3dd3b62e971b16c9e163c4b9ac252f1b6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onionshare/onionshare/compare/v2.6.5...v2.7

Changelog: https://github.com/onionshare/onionshare/releases/tag/v2.7
---
 pkgs/by-name/on/onionshare/fix-paths.patch | 14 +++++++++++---
 pkgs/by-name/on/onionshare/package.nix     |  6 ++++--
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/on/onionshare/fix-paths.patch b/pkgs/by-name/on/onionshare/fix-paths.patch
index 62e69f927b56..82ea2c322c75 100644
--- a/pkgs/by-name/on/onionshare/fix-paths.patch
+++ b/pkgs/by-name/on/onionshare/fix-paths.patch
@@ -1,7 +1,9 @@
+diff --git a/cli/onionshare_cli/common.py b/cli/onionshare_cli/common.py
+index f72ff0e3..62cc8f50 100644
 --- a/onionshare_cli/common.py
 +++ b/onionshare_cli/common.py
-@@ -318,73 +318,12 @@ class Common:
-         return path
+@@ -321,78 +321,13 @@ class Common:
+             return str(path)
  
      def get_tor_paths(self):
 -        if self.platform == "Linux":
@@ -11,6 +13,7 @@
 -            obfs4proxy_file_path = shutil.which("obfs4proxy")
 -            snowflake_file_path = shutil.which("snowflake-client")
 -            meek_client_file_path = shutil.which("meek-client")
+-            webtunnel_file_path = shutil.which("webtunnel-client")
 -            prefix = os.path.dirname(os.path.dirname(tor_path))
 -            tor_geo_ip_file_path = os.path.join(prefix, "share/tor/geoip")
 -            tor_geo_ipv6_file_path = os.path.join(prefix, "share/tor/geoip6")
@@ -37,6 +40,7 @@
 -            obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy.exe")
 -            snowflake_file_path = os.path.join(base_path, "snowflake-client.exe")
 -            meek_client_file_path = os.path.join(base_path, "meek-client.exe")
+-            webtunnel_file_path = os.path.join(base_path, "webtunnel-client.exe")
 -            tor_geo_ip_file_path = os.path.join(base_path, "geoip")
 -            tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
 -
@@ -49,6 +53,7 @@
 -                obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy")
 -                snowflake_file_path = os.path.join(base_path, "snowflake-client")
 -                meek_client_file_path = os.path.join(base_path, "meek-client")
+-                webtunnel_file_path = os.path.join(base_path, "webtunnel-client")
 -                tor_geo_ip_file_path = os.path.join(base_path, "geoip")
 -                tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
 -            else:
@@ -60,6 +65,7 @@
 -                obfs4proxy_file_path = shutil.which("obfs4proxy")
 -                snowflake_file_path = shutil.which("snowflake-client")
 -                meek_client_file_path = shutil.which("meek-client")
+-                webtunnel_file_path = shutil.which("webtunnel-client")
 -                prefix = os.path.dirname(os.path.dirname(tor_path))
 -                tor_geo_ip_file_path = os.path.join(prefix, "share/tor/geoip")
 -                tor_geo_ipv6_file_path = os.path.join(prefix, "share/tor/geoip6")
@@ -71,12 +77,14 @@
 -            obfs4proxy_file_path = "/usr/local/bin/obfs4proxy"
 -            snowflake_file_path = "/usr/local/bin/snowflake-client"
 -            meek_client_file_path = "/usr/local/bin/meek-client"
+-            webtunnel_file_path = "/usr/local/bin/webtunnel-client"
 +        tor_path = "@tor@/bin/tor"
 +        tor_geo_ip_file_path = "@geoip@/share/tor/geoip"
 +        tor_geo_ipv6_file_path = "@geoip@/share/tor/geoip6"
 +        obfs4proxy_file_path = "@obfs4@/bin/obfs4proxy"
-+        snowflake_file_path = "@snowflake@/bin/snowflake-client"
++        snowflake_file_path = "@snowflake@/bin/client"
 +        meek_client_file_path = "@meek@/bin/meek-client"
++        webtunnel_file_path = "@webtunnel@/bin/client"
  
          return (
              tor_path,
diff --git a/pkgs/by-name/on/onionshare/package.nix b/pkgs/by-name/on/onionshare/package.nix
index 7222cb7a442a..06e42d0ae265 100644
--- a/pkgs/by-name/on/onionshare/package.nix
+++ b/pkgs/by-name/on/onionshare/package.nix
@@ -10,6 +10,7 @@
   obfs4,
   snowflake,
   tor,
+  webtunnel,
 
   versionCheckHook,
   gitUpdater,
@@ -18,14 +19,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "onionshare-cli";
-  version = "2.6.5";
+  version = "2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onionshare";
     repo = "onionshare";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RAUTBUU29wON2RLVL7fa2iofMamjXjP2BONP9Bd9ZN0=";
+    hash = "sha256-C7JX6/9j7XmcAZ2Nhq0+Sw/k3b2Fd7ax73Oo63Dcvb0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cli";
@@ -38,6 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         obfs4
         snowflake
         tor
+        webtunnel
         ;
       inherit (tor) geoip;
     })
