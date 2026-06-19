From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libssh2: apply patch for CVE-2026-55200
Date: Fri, 19 Jun 2026 09:23:39 +0000
Message-ID: <533237.patch.58a1b80f2638@nixpkgs.nixlore.dev>
In-Reply-To: <533237@nixpkgs.nixlore.dev>
References: <533237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533237/commits/58a1b80f2638634e8c54039e73ae7e909c3b9704
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libssh2/CVE-2026-55200.patch | 31 ++++++++++++++++++++
 pkgs/by-name/li/libssh2/package.nix          |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/li/libssh2/CVE-2026-55200.patch

diff --git a/pkgs/by-name/li/libssh2/CVE-2026-55200.patch b/pkgs/by-name/li/libssh2/CVE-2026-55200.patch
new file mode 100644
index 000000000000..0ab1ddb2c6aa
--- /dev/null
+++ b/pkgs/by-name/li/libssh2/CVE-2026-55200.patch
@@ -0,0 +1,31 @@
+From 97acf3dfda80c91c3a8c9f2372546301d4a1a7a8 Mon Sep 17 00:00:00 2001
+From: Will Cosgrove <will@panic.com>
+Date: Fri, 12 Jun 2026 15:57:44 -0700
+Subject: [PATCH] transport.c: Additional boundary checks for packet length
+ (#2052)
+
+Add additional bounds checking on packet length to prevent OOB write.
+
+Credit: [TristanInSec](https://github.com/TristanInSec)
+---
+ src/transport.c | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/src/transport.c b/src/transport.c
+index 869fc5a4fa..7925ad33d1 100644
+--- a/src/transport.c
++++ b/src/transport.c
+@@ -645,8 +645,12 @@ int ssh2_transport_read(LIBSSH2_SESSION *session)
+                 total_num = 4;
+ 
+                 p->packet_length = ssh2_ntohu32(block);
+-                if(p->packet_length < 1)
++                if(p->packet_length < 1) {
+                     return LIBSSH2_ERROR_DECRYPT;
++                }
++                else if(p->packet_length > LIBSSH2_PACKET_MAXPAYLOAD) {
++                    return LIBSSH2_ERROR_OUT_OF_BOUNDARY;
++                }
+ 
+                 /* total_num may include size field, however due to existing
+                  * logic it needs to be removed after the entire packet is read
diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index 90c6f6592e0e..c0e137971727 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./CVE-2026-7598.patch # https://github.com/libssh2/libssh2/commit/256d04b60d80bf1190e96b0ad1e91b2174d744b1
     ./CVE-2026-55199.patch # https://github.com/libssh2/libssh2/commit/17626857d20b3c9a1addfa45979dadcee1cd84a4
+    ./CVE-2026-55200.patch # https://github.com/libssh2/libssh2/commit/97acf3dfda80c91c3a8c9f2372546301d4a1a7a8
   ];
 
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
