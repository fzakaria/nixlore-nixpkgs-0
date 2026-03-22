From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn3: fix unused result from proto ParseString
Date: Sun, 22 Mar 2026 00:53:51 +0000
Message-ID: <502078.patch.39667bac1674@nixpkgs.nixlore.dev>
In-Reply-To: <502078@nixpkgs.nixlore.dev>
References: <502078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502078/commits/39667bac1674e067f5b00ff6d533469a354a893d
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously failing with an "unused-result" error. This patches
that fix, and builds properly afterwards. A patch has been submitted to
the development list.
---
 ...lt-from-DcoKeyConfig_ParseFromString.patch | 28 +++++++++++++++++++
 pkgs/by-name/op/openvpn3/package.nix          |  1 +
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/op/openvpn3/0001-handle-result-from-DcoKeyConfig_ParseFromString.patch

diff --git a/pkgs/by-name/op/openvpn3/0001-handle-result-from-DcoKeyConfig_ParseFromString.patch b/pkgs/by-name/op/openvpn3/0001-handle-result-from-DcoKeyConfig_ParseFromString.patch
new file mode 100644
index 000000000000..38878fa02c1e
--- /dev/null
+++ b/pkgs/by-name/op/openvpn3/0001-handle-result-from-DcoKeyConfig_ParseFromString.patch
@@ -0,0 +1,28 @@
+From ee192f35d29ecae64dc00b4736e1870274b58cc8 Mon Sep 17 00:00:00 2001
+From: azban <me@azban.net>
+Date: Sat, 21 Mar 2026 18:41:34 -0600
+Subject: [PATCH] handle result from DcoKeyConfig_ParseFromString
+
+This previously failed with error unused-result. This checks the result and throws an exception if the parsing fails.
+---
+ src/netcfg/netcfg-dco.cpp | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/src/netcfg/netcfg-dco.cpp b/src/netcfg/netcfg-dco.cpp
+index 290c12a8..f41836bf 100644
+--- a/src/netcfg/netcfg-dco.cpp
++++ b/src/netcfg/netcfg-dco.cpp
+@@ -265,7 +265,9 @@ void NetCfgDCO::method_new_key(GVariant *params)
+     std::string key_config = glib2::Value::Extract<std::string>(params, 1);
+ 
+     DcoKeyConfig dco_kc;
+-    dco_kc.ParseFromString(base64->decode(key_config));
++    if (!dco_kc.ParseFromString(base64->decode(key_config))) {
++        throw NetCfgException("Failed to parse DCO key config");
++    }
+ 
+     auto copyKeyDirection = [](const DcoKeyConfig_KeyDirection &src, KoRekey::KeyDirection &dst)
+     {
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index d9e8b9ad99a8..58e4e73c1284 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
   patches = [
     # Should be fixed in v26: https://codeberg.org/OpenVPN/openvpn3-linux/issues/70
     ./v25-latest-linux-fix.patch
+    ./0001-handle-result-from-DcoKeyConfig_ParseFromString.patch
   ];
 
   postPatch = ''
