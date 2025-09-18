From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yasm: fix build with gcc 15
Date: Thu, 18 Sep 2025 23:35:11 +0000
Message-ID: <444163.patch.59b5491d5597@nixpkgs.nixlore.dev>
In-Reply-To: <444163@nixpkgs.nixlore.dev>
References: <444163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444163/commits/59b5491d55978a54d945c4f8875ba1af0345ec6f
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yasm/gcc-15.patch | 17 +++++++++++++++++
 pkgs/by-name/ya/yasm/package.nix  |  5 +++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/ya/yasm/gcc-15.patch

diff --git a/pkgs/by-name/ya/yasm/gcc-15.patch b/pkgs/by-name/ya/yasm/gcc-15.patch
new file mode 100644
index 000000000000..918a058da78d
--- /dev/null
+++ b/pkgs/by-name/ya/yasm/gcc-15.patch
@@ -0,0 +1,17 @@
+diff --git a/libyasm/bitvect.h b/libyasm/bitvect.h
+index 3aee3a53..a13470ad 100644
+--- a/libyasm/bitvect.h
++++ b/libyasm/bitvect.h
+@@ -83,7 +83,11 @@ typedef  Z_longword         *Z_longwordptr;
+     #ifdef MACOS_TRADITIONAL
+         #define boolean Boolean
+     #else
+-        typedef enum boolean { false = FALSE, true = TRUE } boolean;
++        #if __STDC_VERSION__ < 202311L
++             typedef enum boolean { false = FALSE, true = TRUE } boolean;
++        #else
++             typedef bool boolean;
++        #endif
+     #endif
+ #endif
+ 
diff --git a/pkgs/by-name/ya/yasm/package.nix b/pkgs/by-name/ya/yasm/package.nix
index 3577781c9818..f92ff98bfb3f 100644
--- a/pkgs/by-name/ya/yasm/package.nix
+++ b/pkgs/by-name/ya/yasm/package.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
     sha256 = "0gv0slmm0qpq91za3v2v9glff3il594x5xsrbgab7xcmnh0ndkix";
   };
 
+  patches = [
+    # https://github.com/yasm/yasm/pull/287
+    ./gcc-15.patch
+  ];
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   meta = with lib; {
