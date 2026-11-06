From: "absintheg" <289622555+absintheg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos-firewall-tool: move close option next to open
Date: Fri, 06 Nov 2026 11:50:05 +0000
Message-ID: <583983.patch.02dffbadea0a@nixpkgs.nixlore.dev>
In-Reply-To: <583983@nixpkgs.nixlore.dev>
References: <583983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583983/commits/02dffbadea0abd9f552f9103c7113ff8e8900e8a
X-GitHub-Login: absintheg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-firewall-tool/nixos-firewall-tool   | 26 +++++++++----------
 .../nixos-firewall-tool/nixos-firewall-tool.1 |  9 ++++---
 2 files changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
index 944a0d30b934..792af6e14bf5 100755
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
@@ -29,15 +29,15 @@ Open TCP port:
 Open UDP port:
   nixos-firewall-tool open udp 51820
 
-Show all firewall rules:
-  nixos-firewall-tool show
-
 Close TCP port:
   nixos-firewall-tool close tcp 8888
 
 Close UDP port:
   nixos-firewall-tool close udp 51820
 
+Show all firewall rules:
+  nixos-firewall-tool show
+
 Reset firewall configuration to system settings:
   nixos-firewall-tool reset"
 }
@@ -66,16 +66,6 @@ case $1 in
         ;;
     esac
   ;;
-  "show")
-    case $BACKEND in
-      iptables)
-        ip46tables --numeric --list nixos-fw
-        ;;
-      nftables)
-        nft list table inet nixos-fw
-        ;;
-    esac
-  ;;
   "close")
     if [[ -z ${2+x} ]] || [[ -z ${3+x} ]]; then
       show_help
@@ -94,6 +84,16 @@ case $1 in
         ;;
     esac
   ;;
+  "show")
+    case $BACKEND in
+      iptables)
+        ip46tables --numeric --list nixos-fw
+        ;;
+      nftables)
+        nft list table inet nixos-fw
+        ;;
+    esac
+  ;;
   "reset")
     case $BACKEND in
       iptables)
diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.1 b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.1
index 873ab0c93e9c..ad589b733d85 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.1
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.1
@@ -10,11 +10,14 @@ Open TCP port:
 Open UDP port:
   nixos-firewall-tool open udp 51820
 
+Close TCP port:
+  nixos-firewall-tool close tcp 8888
+
+Close UDP port:
+  nixos-firewall-tool close udp 51820
+
 Show all firewall rules:
   nixos-firewall-tool show
 
-Close a temporarily opened port:
-  nixos-firewall-tool close tcp 8888
-
 Reset firewall configuration to system settings:
   nixos-firewall-tool reset
