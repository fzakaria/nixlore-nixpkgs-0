From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libr3: fix build on darwin
Date: Thu, 12 Nov 2026 10:51:57 +0000
Message-ID: <587120.patch.474d33f49df6@nixpkgs.nixlore.dev>
In-Reply-To: <587120@nixpkgs.nixlore.dev>
References: <587120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587120/commits/474d33f49df6034acd4e68f2269756639a5c2851
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node.c accesses the IPv6 address through glibc's internal
`__in6_u.__u6_addr32` member, which does not exist on other libcs.
Read the 32-bit words from the POSIX `s6_addr` byte array instead.

Upstream issue: https://github.com/c9s/r3/issues/175

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../by-name/li/libr3/fix-in6-addr-portability.patch | 13 +++++++++++++
 pkgs/by-name/li/libr3/package.nix                   |  6 ++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/li/libr3/fix-in6-addr-portability.patch

diff --git a/pkgs/by-name/li/libr3/fix-in6-addr-portability.patch b/pkgs/by-name/li/libr3/fix-in6-addr-portability.patch
new file mode 100644
index 000000000000..fb66f5bccfba
--- /dev/null
+++ b/pkgs/by-name/li/libr3/fix-in6-addr-portability.patch
@@ -0,0 +1,13 @@
+--- a/src/node.c
++++ b/src/node.c
+@@ -975,7 +975,9 @@
+                 continue;
+             }
+ 
+-            unsigned int r2_addr = ntohl(addr6.__in6_u.__u6_addr32[i]);
++            uint32_t r2_word;
++            memcpy(&r2_word, &addr6.s6_addr[i * 4], sizeof(r2_word));
++            unsigned int r2_addr = ntohl(r2_word);
+             if (r1->remote_addr_v6[i] >> bits != r2_addr >> bits) {
+                 return -1;
+             }
diff --git a/pkgs/by-name/li/libr3/package.nix b/pkgs/by-name/li/libr3/package.nix
index a63b2a42329d..e7c7e3af607a 100644
--- a/pkgs/by-name/li/libr3/package.nix
+++ b/pkgs/by-name/li/libr3/package.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qsnkzciPuBoz2ZJWQUEjieBIY5ix2coFTJaGtDBH6uo=";
   };
 
+  patches = [
+    # Use the portable s6_addr instead of glibc's internal __in6_u
+    # https://github.com/c9s/r3/issues/175
+    ./fix-in6-addr-portability.patch
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
