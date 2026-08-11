From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dracut: 111 -> 112
Date: Tue, 11 Aug 2026 06:03:11 +0000
Message-ID: <551364.patch.dd3c552412fb@nixpkgs.nixlore.dev>
In-Reply-To: <551364@nixpkgs.nixlore.dev>
References: <551364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551364/commits/dd3c552412fbbc08a5fa7d4e612db381505a8238
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/dracut-ng/dracut/blob/112/NEWS.md

Apply the upstream fix for CVE-2026-15816, which is not included in 112. Remove the CVE-2026-6893 patch included in 112.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/dr/dracut/CVE-2026-6893.patch | 126 ---------------------
 pkgs/by-name/dr/dracut/package.nix         |  14 ++-
 2 files changed, 9 insertions(+), 131 deletions(-)
 delete mode 100644 pkgs/by-name/dr/dracut/CVE-2026-6893.patch

diff --git a/pkgs/by-name/dr/dracut/CVE-2026-6893.patch b/pkgs/by-name/dr/dracut/CVE-2026-6893.patch
deleted file mode 100644
index d770c1e9625a..000000000000
--- a/pkgs/by-name/dr/dracut/CVE-2026-6893.patch
+++ /dev/null
@@ -1,126 +0,0 @@
-diff --git a/modules.d/35network-legacy/dhclient-script.sh b/modules.d/35network-legacy/dhclient-script.sh
-index 0cb00ab..ae68952 100755
---- a/modules.d/35network-legacy/dhclient-script.sh
-+++ b/modules.d/35network-legacy/dhclient-script.sh
-@@ -20,11 +20,11 @@ setup_interface() {
-     mask=$new_subnet_mask
-     bcast=$new_broadcast_address
-     gw=${new_routers%%,*}
--    domain=$new_domain_name
-+    domain=$(printf -- "%s" "$new_domain_name" | tr -d '[:cntrl:]')
-     # get rid of control chars
-     search=$(printf -- "%s" "$new_domain_search" | tr -d '[:cntrl:]')
-     namesrv=$new_domain_name_servers
--    hostname=$new_host_name
-+    hostname=$(printf '%s' "$new_host_name" | tr -d -c 'a-zA-Z0-9.-')
-     [ -n "$new_dhcp_lease_time" ] && lease_time=$new_dhcp_lease_time
-     [ -n "$new_max_life" ] && lease_time=$new_max_life
-     preferred_lft=$lease_time
-@@ -56,20 +56,32 @@ setup_interface() {
-         ${preferred_lft:+preferred_lft ${preferred_lft}}
- 
-     if [ -n "$gw" ]; then
--        if [ "$mask" = "255.255.255.255" ]; then
--            # point-to-point connection => set explicit route to gateway
--            echo ip route add "$gw" dev "$netif" > /tmp/net."$netif".gw
--        fi
-+        gw_check=0
-+        for g in $gw; do
-+            case "$g" in
-+                *[!0-9.]*)
-+                    gw_check=1
-+                    break
-+                    ;;
-+            esac
-+        done
- 
--        echo "$gw" | {
--            IFS=' ' read -r main_gw other_gw
--            echo ip route replace default via "$main_gw" dev "$netif" >> /tmp/net."$netif".gw
--            if [ -n "$other_gw" ]; then
--                for g in $other_gw; do
--                    echo ip route add default via "$g" dev "$netif" >> /tmp/net."$netif".gw
--                done
--            fi
--        }
-+        if [ $gw_check -eq 0 ]; then
-+            if [ "$mask" = "255.255.255.255" ]; then
-+                # point-to-point connection => set explicit route to gateway
-+                echo ip route add "$gw" dev "$netif" > /tmp/net."$netif".gw
-+            fi
-+
-+            echo "$gw" | {
-+                IFS=' ' read -r main_gw other_gw
-+                echo ip route replace default via "$main_gw" dev "$netif" >> /tmp/net."$netif".gw
-+                if [ -n "$other_gw" ]; then
-+                    for g in $other_gw; do
-+                        echo ip route add default via "$g" dev "$netif" >> /tmp/net."$netif".gw
-+                    done
-+                fi
-+            }
-+        fi
-     fi
- 
-     if getargbool 1 rd.peerdns; then
-@@ -82,15 +94,15 @@ setup_interface() {
-     fi
-     # Note: hostname can be fqdn OR short hostname, so chop off any
-     # trailing domain name and explicitly add any domain if set.
--    [ -n "$hostname" ] && echo "echo ${hostname%."$domain"}${domain:+.$domain} > /proc/sys/kernel/hostname" > /tmp/net."$netif".hostname
-+    [ -n "$hostname" ] && echo "echo '${hostname%."$domain"}${domain:+.$domain}' > /proc/sys/kernel/hostname" > /tmp/net."$netif".hostname
- }
- 
- setup_interface6() {
--    domain=$new_domain_name
-+    domain=$(printf -- "%s" "$new_domain_name" | tr -d '[:cntrl:]')
-     # get rid of control chars
-     search=$(printf -- "%s" "$new_dhcp6_domain_search" | tr -d '[:cntrl:]')
-     namesrv=$new_dhcp6_name_servers
--    hostname=$new_host_name
-+    hostname=$(printf '%s' "$new_host_name" | tr -d -c 'a-zA-Z0-9.-')
-     [ -n "$new_dhcp_lease_time" ] && lease_time=$new_dhcp_lease_time
-     [ -n "$new_max_life" ] && lease_time=$new_max_life
-     preferred_lft=$lease_time
-@@ -105,7 +117,7 @@ setup_interface6() {
- 
-     # Note: hostname can be fqdn OR short hostname, so chop off any
-     # trailing domain name and explicitly add any domain if set.
--    [ -n "$hostname" ] && echo "echo ${hostname%."$domain"}${domain:+.$domain} > /proc/sys/kernel/hostname" > /tmp/net."$netif".hostname
-+    [ -n "$hostname" ] && echo "echo '${hostname%."$domain"}${domain:+.$domain}' > /proc/sys/kernel/hostname" > /tmp/net."$netif".hostname
- }
- 
- parse_option_121() {
-@@ -113,16 +125,18 @@ parse_option_121() {
-     # Each route is: <mask_width> <dest_octets...> <gateway_4_octets>
-     # mask_width determines how many destination octets follow (0-4)
-     #
--    # This version validates arguments before operations to prevent
--    # "integer expression expected" and "shift count out of range" errors.
-+    # Validate all arguments are numeric upfront to prevent
-+    # shell injection via crafted octets in destination/gateway.
-+    for _octet in "$@"; do
-+        case "$_octet" in
-+            '' | *[!0-9]*) return 0 ;;
-+        esac
-+    done
- 
-     while [ $# -ge 5 ]; do
-         mask="$1"
- 
-         # Validate mask is a number between 0-32
--        case "$mask" in
--            '' | *[!0-9]*) return 0 ;;
--        esac
-         if [ "$mask" -lt 0 ] 2> /dev/null || [ "$mask" -gt 32 ] 2> /dev/null; then
-             return 0
-         fi
-@@ -150,9 +164,6 @@ parse_option_121() {
-         # Check if destination is multicast (224.0.0.0 - 239.255.255.255)
-         multicast=0
-         if [ $need_dest -ge 1 ]; then
--            case "$1" in
--                '' | *[!0-9]*) return 0 ;;
--            esac
-             if [ "$1" -ge 224 ] 2> /dev/null && [ "$1" -lt 240 ] 2> /dev/null; then
-                 multicast=1
-             fi
diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix
index dc479789b0d8..c083b549b618 100644
--- a/pkgs/by-name/dr/dracut/package.nix
+++ b/pkgs/by-name/dr/dracut/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   gitUpdater,
   makeBinaryWrapper,
   pkg-config,
@@ -29,19 +30,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dracut";
-  version = "111";
+  version = "112";
 
   src = fetchFromGitHub {
     owner = "dracut-ng";
     repo = "dracut";
     tag = finalAttrs.version;
-    hash = "sha256-2jdS7/LGuLSBBXv1R/o8yjgwdXl2l2wNbZWxq01wSb0";
+    hash = "sha256-aER+3EbJP3HCBuei+oLHzt/j90fpWj5NgyhMTx3V/YQ=";
   };
 
-  # Patch from https://github.com/dracut-ng/dracut/commit/11577739221ff38c1fd29abbba51a6c797376ed6 included in main branch.
-  # Adapted to version 111 (line number and small formatting diff)
+  # Remove with the first release containing c4d555716d569038ca38365741e94ee07908f261.
   patches = [
-    ./CVE-2026-6893.patch
+    (fetchpatch2 {
+      name = "CVE-2026-15816.patch";
+      url = "https://github.com/dracut-ng/dracut/commit/c4d555716d569038ca38365741e94ee07908f261.patch?full_index=1";
+      hash = "sha256-UpeoiMyQgvwMNOjX39v0IQSIlwvM+MczyPKPRWmT6vQ=";
+    })
   ];
 
   strictDeps = true;
