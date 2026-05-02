From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popa3d: fix build with gcc15
Date: Sat, 02 May 2026 22:56:12 +0000
Message-ID: <515989.patch.25e357e2dfcc@nixpkgs.nixlore.dev>
In-Reply-To: <515989@nixpkgs.nixlore.dev>
References: <515989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515989/commits/25e357e2dfccd094350c9f5d3da30c75026a283b
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popa3d/fix-gcc15.patch | 22 ++++++++++++++++++++++
 pkgs/by-name/po/popa3d/package.nix     |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/po/popa3d/fix-gcc15.patch

diff --git a/pkgs/by-name/po/popa3d/fix-gcc15.patch b/pkgs/by-name/po/popa3d/fix-gcc15.patch
new file mode 100644
index 000000000000..77bdca589721
--- /dev/null
+++ b/pkgs/by-name/po/popa3d/fix-gcc15.patch
@@ -0,0 +1,22 @@
+diff --git a/standalone.c b/standalone.c
+index 216d937..2bce0e8 100644
+--- a/standalone.c
++++ b/standalone.c
+@@ -108,7 +108,7 @@ int do_standalone(void)
+ int main(void)
+ #endif
+ {
+-	int true = 1;
++	int opt = 1;
+ 	int sock, new;
+ 	struct sockaddr_in addr;
+ 	socklen_t addrlen;
+@@ -123,7 +123,7 @@ int main(void)
+ 		return log_error("socket");
+ 
+ 	if (setsockopt(sock, SOL_SOCKET, SO_REUSEADDR,
+-	    (void *)&true, sizeof(true)))
++	    (void *)&opt, sizeof(opt)))
+ 		return log_error("setsockopt");
+ 
+ 	memset(&addr, 0, sizeof(addr));
diff --git a/pkgs/by-name/po/popa3d/package.nix b/pkgs/by-name/po/popa3d/package.nix
index f617760672a5..5a2c6b9680c7 100644
--- a/pkgs/by-name/po/popa3d/package.nix
+++ b/pkgs/by-name/po/popa3d/package.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-openssl.patch
     ./use-glibc-crypt.patch
     ./enable-standalone-mode.patch
+    ./fix-gcc15.patch
   ];
 
   enableParallelBuilding = true;
