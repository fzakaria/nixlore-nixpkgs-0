From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-ares: 1.34.5 -> 1.34.6
Date: Tue, 09 Dec 2025 00:17:50 +0000
Message-ID: <469130.patch.9999bd59d078@nixpkgs.nixlore.dev>
In-Reply-To: <469130@nixpkgs.nixlore.dev>
References: <469130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469130/commits/9999bd59d0785859cf4472900448f98ae533c634
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://c-ares.org/changelog.html#1_34_6
https://github.com/c-ares/c-ares/security/advisories/GHSA-jq53-42q6-pqr5

Fixes: CVE-2025-62408
---
 pkgs/development/libraries/c-ares/default.nix |  9 +---
 .../c-ares/fix-link-local-dns-servers.patch   | 50 -------------------
 2 files changed, 2 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/development/libraries/c-ares/fix-link-local-dns-servers.patch

diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
index 3bd0f48bc8f6..9dfa4a1679ea 100644
--- a/pkgs/development/libraries/c-ares/default.nix
+++ b/pkgs/development/libraries/c-ares/default.nix
@@ -18,19 +18,14 @@
 
 stdenv.mkDerivation rec {
   pname = "c-ares";
-  version = "1.34.5";
+  version = "1.34.6";
 
   src = fetchurl {
     # Note: tag name varies in some versions, e.g. v1.30.0, c-ares-1_17_0.
     url = "https://github.com/c-ares/c-ares/releases/download/v${version}/c-ares-${version}.tar.gz";
-    hash = "sha256-fZNXkOmvCBwlxJX9E8LPzaR5KYNBjpY1jvbnMg7gY0Y=";
+    hash = "sha256-kS3XzDs+innFL9f7nA9Ozwqqc+Re/aiAJmotbia4TvU=";
   };
 
-  patches = [
-    # Fix being unable to use Ipv6 link-local DNS servers. See: https://github.com/c-ares/c-ares/pull/997.
-    ./fix-link-local-dns-servers.patch
-  ];
-
   outputs = [
     "out"
     "dev"
diff --git a/pkgs/development/libraries/c-ares/fix-link-local-dns-servers.patch b/pkgs/development/libraries/c-ares/fix-link-local-dns-servers.patch
deleted file mode 100644
index 07a5b5f2084c..000000000000
--- a/pkgs/development/libraries/c-ares/fix-link-local-dns-servers.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 0fbeb87f65ad9e9e6cead10d778291db71489f34 Mon Sep 17 00:00:00 2001
-From: iucoen <68678186+iucoen@users.noreply.github.com>
-Date: Thu, 5 Jun 2025 20:08:43 -0700
-Subject: [PATCH] Fix IPv6 link-local nameservers in /etc/resolv.conf (#997)
-
-There are two issues that broke link-local nameservers in resolv.conf
-1. channel->sock_funcs needs to be initialized before
-ares_init_by_sysconfig()
-2. The aif_nametoindex and aif_indextoname function pointers were not
-initlized at all.
----
- src/lib/ares_init.c                 | 4 ++--
- src/lib/ares_set_socket_functions.c | 2 ++
- 2 files changed, 4 insertions(+), 2 deletions(-)
-
-diff --git a/src/lib/ares_init.c b/src/lib/ares_init.c
-index ae78262a11..ce6181833c 100644
---- a/src/lib/ares_init.c
-+++ b/src/lib/ares_init.c
-@@ -271,6 +271,8 @@ int ares_init_options(ares_channel_t           **channelptr,
-     goto done;
-   }
- 
-+  ares_set_socket_functions_def(channel);
-+
-   /* Initialize Server List */
-   channel->servers =
-     ares_slist_create(channel->rand_state, server_sort_cb, server_destroy_cb);
-@@ -346,8 +348,6 @@ int ares_init_options(ares_channel_t           **channelptr,
-     goto done;
-   }
- 
--  ares_set_socket_functions_def(channel);
--
-   /* Initialize the event thread */
-   if (channel->optmask & ARES_OPT_EVENT_THREAD) {
-     ares_event_thread_t *e = NULL;
-diff --git a/src/lib/ares_set_socket_functions.c b/src/lib/ares_set_socket_functions.c
-index cfe434327d..9994e81df5 100644
---- a/src/lib/ares_set_socket_functions.c
-+++ b/src/lib/ares_set_socket_functions.c
-@@ -127,6 +127,8 @@ ares_status_t
-     channel->sock_funcs.asendto      = funcs->asendto;
-     channel->sock_funcs.agetsockname = funcs->agetsockname;
-     channel->sock_funcs.abind        = funcs->abind;
-+    channel->sock_funcs.aif_nametoindex = funcs->aif_nametoindex;
-+    channel->sock_funcs.aif_indextoname = funcs->aif_indextoname;
-   }
- 
-   /* Implement newer versions here ...*/
\ No newline at end of file
