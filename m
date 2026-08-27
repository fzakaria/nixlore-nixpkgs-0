From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/76] linuxPackages.amneziawg: 3.1.20260812 -> 3.1.20260827
Date: Thu, 27 Aug 2026 19:20:30 +0000
Message-ID: <557137.patch.f1c736c81b50@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/f1c736c81b500c9c9f132da3121c6986307abe69
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compat fixes merged upstream.
---
 pkgs/os-specific/linux/amneziawg/default.nix  |  10 +-
 pkgs/os-specific/linux/amneziawg/sk-715.patch | 115 ------------------
 2 files changed, 2 insertions(+), 123 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/amneziawg/sk-715.patch

diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
index a73d8a12a10a..56612c1838ca 100644
--- a/pkgs/os-specific/linux/amneziawg/default.nix
+++ b/pkgs/os-specific/linux/amneziawg/default.nix
@@ -9,21 +9,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amneziawg";
-  version = "3.1.20260812";
+  version = "3.1.20260827";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amneziawg-linux-kernel-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dJ7Au4J8iPlphSzTa3Gol/LMlroroSc2IUmXZfjA0k8=";
+    hash = "sha256-jRpYf3J6lVWgo+TNOz1Np27RAYc6Ap22Iu9T2NM0lyU=";
   };
 
-  patches = [
-    # Compatibility fixes for kernel 7.1.5+, 7.2
-    # Submitted upstream: https://github.com/amnezia-vpn/amneziawg-linux-kernel-module/pull/194
-    ./sk-715.patch
-  ];
-
   sourceRoot = "${finalAttrs.src.name}/src";
   hardeningDisable = [ "pic" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
diff --git a/pkgs/os-specific/linux/amneziawg/sk-715.patch b/pkgs/os-specific/linux/amneziawg/sk-715.patch
deleted file mode 100644
index 165025099dc7..000000000000
--- a/pkgs/os-specific/linux/amneziawg/sk-715.patch
+++ /dev/null
@@ -1,115 +0,0 @@
-diff --git a/compat/compat.h b/compat/compat.h
-index 3be1113..f5437cc 100644
---- a/compat/compat.h
-+++ b/compat/compat.h
-@@ -1444,4 +1444,23 @@ static inline void __compat_chacha20_crypt(struct chacha_state *state,
- 
- #endif
- 
-+/*
-+* API break in 7.2, backported to 7.1.5 but no other stable series
-+* https://github.com/torvalds/linux/commit/2cba193628fe523cee6dd61938db2c4563ce15a9
-+* https://github.com/torvalds/linux/commit/944bfc1b1c6fe9417668006aae7124886bcca038
-+*/
-+#if LINUX_VERSION_CODE < KERNEL_VERSION(7, 1, 5)
-+#include <net/udp_tunnel.h>
-+#define setup_udp_tunnel_sock(net, sk, sock_cfg) setup_udp_tunnel_sock(net, sk->sk_socket, sock_cfg)
-+#define udp_tunnel_sock_release(sk) udp_tunnel_sock_release(sk->sk_socket)
-+#endif
-+
-+/*
-+* WQ_PERCPU introduced in 6.18, not passing it is deprecated and causes a splat in 7.2
-+* https://github.com/torvalds/linux/commit/21c05ca88a548ca1353cbef189c97d4f03b90692
-+*/
-+#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 18, 0)
-+#define WQ_PERCPU 0
-+#endif
-+
- #endif /* _WG_COMPAT_H */
-diff --git a/device.c b/device.c
-index c8f4312..011e718 100644
---- a/device.c
-+++ b/device.c
-@@ -379,7 +379,7 @@ static int wg_newlink(struct net_device *dev,
- #endif
- 
- 	wg->handshake_receive_wq = alloc_workqueue("wg-kex-%s",
--			WQ_CPU_INTENSIVE | WQ_FREEZABLE, 0, dev->name);
-+			WQ_CPU_INTENSIVE | WQ_FREEZABLE | WQ_PERCPU, 0, dev->name);
- 	if (!wg->handshake_receive_wq)
- 		goto err_free_tstats;
- 
-@@ -389,7 +389,7 @@ static int wg_newlink(struct net_device *dev,
- 		goto err_destroy_handshake_receive;
- 
- 	wg->packet_crypt_wq = alloc_workqueue("wg-crypt-%s",
--			WQ_CPU_INTENSIVE | WQ_MEM_RECLAIM, 0, dev->name);
-+			WQ_CPU_INTENSIVE | WQ_MEM_RECLAIM | WQ_PERCPU, 0, dev->name);
- 	if (!wg->packet_crypt_wq)
- 		goto err_destroy_handshake_send;
- 
-diff --git a/netlink.c b/netlink.c
-index b1da877..28f1efa 100644
---- a/netlink.c
-+++ b/netlink.c
-@@ -172,8 +172,8 @@ static inline int parse_ipv4_prefix(const char *prefix_str, struct ipv4_prefix *
- 	if (slash - prefix_str >= INET_ADDRSTRLEN)
- 		return -EINVAL;
- 
--	strncpy(addr_str, prefix_str, slash - prefix_str);
--	addr_str[slash - prefix_str] = '\0';
-+	// strscpy count includes null terminator
-+	strscpy(addr_str, prefix_str, slash - prefix_str + 1);
- 
- 	ret = kstrtoint(slash + 1, 10, &prefix->prefix_len);
- 	if (ret < 0)
-@@ -231,8 +231,8 @@ static inline int parse_ipv6_prefix(const char *prefix_str, struct ipv6_prefix *
- 	if (slash - prefix_str >= INET6_ADDRSTRLEN)
- 		return -EINVAL;
- 
--	strncpy(addr_str, prefix_str, slash - prefix_str);
--	addr_str[slash - prefix_str] = '\0';
-+	// strscpy count includes null terminator
-+	strscpy(addr_str, prefix_str, slash - prefix_str + 1);
- 
- 	ret = kstrtoint(slash + 1, 10, &prefix->prefix_len);
- 	if (ret < 0)
-diff --git a/socket.c b/socket.c
-index 24bf1ab..a84bdb2 100644
---- a/socket.c
-+++ b/socket.c
-@@ -375,7 +375,7 @@ static void sock_free(struct sock *sock)
- 	if (unlikely(!sock))
- 		return;
- 	sk_clear_memalloc(sock);
--	udp_tunnel_sock_release(sock->sk_socket);
-+	udp_tunnel_sock_release(sock);
- }
- 
- static void set_sock_opts(struct socket *sock)
-@@ -429,14 +429,14 @@ retry:
- 		goto out;
- 	}
- 	set_sock_opts(new4);
--	setup_udp_tunnel_sock(net, new4, &cfg);
-+	setup_udp_tunnel_sock(net, new4->sk, &cfg);
- 
- #if IS_ENABLED(CONFIG_IPV6)
- 	if (ipv6_mod_enabled()) {
- 		port6.local_udp_port = inet_sk(new4->sk)->inet_sport;
- 		ret = udp_sock_create(net, &port6, &new6);
- 		if (ret < 0) {
--			udp_tunnel_sock_release(new4);
-+			udp_tunnel_sock_release(new4->sk);
- 			if (ret == -EADDRINUSE && !port && retries++ < 100)
- 				goto retry;
- 			pr_err("%s: Could not create IPv6 socket\n",
-@@ -444,7 +444,7 @@ retry:
- 			goto out;
- 		}
- 		set_sock_opts(new6);
--		setup_udp_tunnel_sock(net, new6, &cfg);
-+		setup_udp_tunnel_sock(net, new6->sk, &cfg);
- 	}
- #endif
- 
