From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcpflow: fix IP payload length out-of-bounds read
Date: Tue, 03 Nov 2026 15:23:45 +0000
Message-ID: <582722.patch.793d75e974a4@nixpkgs.nixlore.dev>
In-Reply-To: <582722@nixpkgs.nixlore.dev>
References: <582722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582722/commits/793d75e974a4c2490625d99ea6410058fd526896
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d861d9d14d87cd2440924959ce05ab8842238fc)
---
 .../fix-ip-payload-length-oob-read.patch      | 39 +++++++++++++++++++
 pkgs/by-name/tc/tcpflow/package.nix           |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/tc/tcpflow/fix-ip-payload-length-oob-read.patch

diff --git a/pkgs/by-name/tc/tcpflow/fix-ip-payload-length-oob-read.patch b/pkgs/by-name/tc/tcpflow/fix-ip-payload-length-oob-read.patch
new file mode 100644
index 000000000000..d2d7518a059f
--- /dev/null
+++ b/pkgs/by-name/tc/tcpflow/fix-ip-payload-length-oob-read.patch
@@ -0,0 +1,39 @@
+--- a/src/tcpdemux.cpp
++++ b/src/tcpdemux.cpp
+@@ -739,13 +739,19 @@
+     size_t ip_header_len = ip_header->ip_hl * 4;
+ 
+     /* make sure there's some data */
+-    if (ip_header_len > ip_len) {
++    if (ip_header_len < sizeof(struct be13::ip4) ||
++        ip_header_len > ip_len ||
++        ip_header_len > pi.ip_datalen) {
+ 	DEBUG(6) ("received truncated IP datagram!");
+ 	return -1;
+     }
+ 
+     /* do TCP processing, faking an ipv6 address  */
+-    uint16_t ip_payload_len = ip_len - ip_header_len;
++    size_t ip_payload_len = ip_len - ip_header_len;
++    size_t captured_payload_len = pi.ip_datalen - ip_header_len;
++    if (ip_payload_len > captured_payload_len) {
++        ip_payload_len = captured_payload_len;
++    }
+     ipaddr src(ip_header->ip_src.addr);
+     ipaddr dst(ip_header->ip_dst.addr);
+     return (this->*tcp_processor)(src, dst ,AF_INET,
+@@ -779,7 +785,13 @@
+     }
+ 
+     /* do TCP processing */
+-    uint16_t ip_payload_len = ntohs(ip_header->ip6_ctlun.ip6_un1.ip6_un1_plen);
++    size_t ip_payload_len = ntohs(ip_header->ip6_ctlun.ip6_un1.ip6_un1_plen);
++    size_t captured_payload_len = pi.ip_datalen - sizeof(struct be13::ip6_hdr);
++    if (ip_payload_len > captured_payload_len) {
++	DEBUG(6) ("warning: captured only %ld bytes of %ld-byte IPv6 payload",
++		 (long) captured_payload_len, (long) ip_payload_len);
++        ip_payload_len = captured_payload_len;
++    }
+     ipaddr src(ip_header->ip6_src.addr.addr8);
+     ipaddr dst(ip_header->ip6_dst.addr.addr8);
+ 
diff --git a/pkgs/by-name/tc/tcpflow/package.nix b/pkgs/by-name/tc/tcpflow/package.nix
index 21adce604cc2..5c12934266d3 100644
--- a/pkgs/by-name/tc/tcpflow/package.nix
+++ b/pkgs/by-name/tc/tcpflow/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    ./fix-ip-payload-length-oob-read.patch
+  ];
+
   nativeBuildInputs = [
     automake
     autoconf
