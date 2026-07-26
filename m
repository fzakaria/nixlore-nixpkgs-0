From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.amneziawg: 1.0.20260611 -> 1.0.20260725
Date: Sun, 26 Jul 2026 18:51:32 +0000
Message-ID: <546030.patch.0b8bbce6ff92@nixpkgs.nixlore.dev>
In-Reply-To: <546030@nixpkgs.nixlore.dev>
References: <546030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546030/commits/0b8bbce6ff929f17c88428648c05955514bb1ee8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amnezia-vpn/amneziawg-linux-kernel-module/compare/v1.0.20260611...v1.0.20260725

Also pick patch to fix build with kernel 7.1.5.
---
 pkgs/os-specific/linux/amneziawg/default.nix  |  9 ++-
 pkgs/os-specific/linux/amneziawg/sk-715.patch | 65 +++++++++++++++++++
 2 files changed, 72 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/linux/amneziawg/sk-715.patch

diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
index 9a0dc5751153..e3a6bb9b9f18 100644
--- a/pkgs/os-specific/linux/amneziawg/default.nix
+++ b/pkgs/os-specific/linux/amneziawg/default.nix
@@ -9,15 +9,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amneziawg";
-  version = "1.0.20260611";
+  version = "1.0.20260725";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amneziawg-linux-kernel-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eMApc7VHWB1GL8YWdAS7HyEgkV/nkLjwBMOP+gtuHOE=";
+    hash = "sha256-7tfiZa5K80fmE27rwXtfMvbjUqd3+Q1w2ItAU4YrpFw=";
   };
 
+  patches = [
+    # Submitted upstream: https://github.com/amnezia-vpn/amneziawg-linux-kernel-module/pull/194
+    ./sk-715.patch
+  ];
+
   sourceRoot = "${finalAttrs.src.name}/src";
   hardeningDisable = [ "pic" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
diff --git a/pkgs/os-specific/linux/amneziawg/sk-715.patch b/pkgs/os-specific/linux/amneziawg/sk-715.patch
new file mode 100644
index 000000000000..563e5fa51d17
--- /dev/null
+++ b/pkgs/os-specific/linux/amneziawg/sk-715.patch
@@ -0,0 +1,65 @@
+commit 9ec3a508c89a9929c0d6d7348402ec67a57593bf
+Author: K900 <me@0upti.me>
+Date:   2026-07-26 21:39:56 +0300
+
+    socket, compat: fix build with kernel 7.1.5+
+
+diff --git a/compat/compat.h b/compat/compat.h
+index e362198..8696643 100644
+--- a/compat/compat.h
++++ b/compat/compat.h
+@@ -1415,4 +1415,15 @@ static inline struct dst_entry *ip6_dst_lookup_flow(struct net *net, const struc
+ }
+ #endif
+ 
++/*
++* API break in 7.2, backported to 7.1.5 but no other stable series
++* https://github.com/torvalds/linux/commit/2cba193628fe523cee6dd61938db2c4563ce15a9
++* https://github.com/torvalds/linux/commit/944bfc1b1c6fe9417668006aae7124886bcca038
++*/
++#if LINUX_VERSION_CODE < KERNEL_VERSION(7, 1, 5)
++#include <net/udp_tunnel.h>
++#define setup_udp_tunnel_sock(net, sk, sock_cfg) setup_udp_tunnel_sock(net, sk->sk_socket, sock_cfg)
++#define udp_tunnel_sock_release(sk) udp_tunnel_sock_release(sk->sk_socket)
++#endif
++
+ #endif /* _WG_COMPAT_H */
+diff --git a/socket.c b/socket.c
+index b4d38b1..0ce571c 100644
+--- a/socket.c
++++ b/socket.c
+@@ -341,7 +341,7 @@ static void sock_free(struct sock *sock)
+ 	if (unlikely(!sock))
+ 		return;
+ 	sk_clear_memalloc(sock);
+-	udp_tunnel_sock_release(sock->sk_socket);
++	udp_tunnel_sock_release(sock);
+ }
+ 
+ static void set_sock_opts(struct socket *sock)
+@@ -395,14 +395,14 @@ retry:
+ 		goto out;
+ 	}
+ 	set_sock_opts(new4);
+-	setup_udp_tunnel_sock(net, new4, &cfg);
++	setup_udp_tunnel_sock(net, new4->sk, &cfg);
+ 
+ #if IS_ENABLED(CONFIG_IPV6)
+ 	if (ipv6_mod_enabled()) {
+ 		port6.local_udp_port = inet_sk(new4->sk)->inet_sport;
+ 		ret = udp_sock_create(net, &port6, &new6);
+ 		if (ret < 0) {
+-			udp_tunnel_sock_release(new4);
++			udp_tunnel_sock_release(new4->sk);
+ 			if (ret == -EADDRINUSE && !port && retries++ < 100)
+ 				goto retry;
+ 			pr_err("%s: Could not create IPv6 socket\n",
+@@ -410,7 +410,7 @@ retry:
+ 			goto out;
+ 		}
+ 		set_sock_opts(new6);
+-		setup_udp_tunnel_sock(net, new6, &cfg);
++		setup_udp_tunnel_sock(net, new6->sk, &cfg);
+ 	}
+ #endif
+ 
