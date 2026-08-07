From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] curlWithGnuTls: move to pkgs/by-name
Date: Fri, 07 Aug 2026 19:33:49 +0000
Message-ID: <550289.patch.96f201d32b4b@nixpkgs.nixlore.dev>
In-Reply-To: <550289@nixpkgs.nixlore.dev>
References: <550289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550289/commits/96f201d32b4b7ec47ca729d53f68af31f05f9806
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlWithGnuTls/package.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix            |  6 ------
 2 files changed, 17 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/cu/curlWithGnuTls/package.nix

diff --git a/pkgs/by-name/cu/curlWithGnuTls/package.nix b/pkgs/by-name/cu/curlWithGnuTls/package.nix
new file mode 100644
index 000000000000..c99709281a69
--- /dev/null
+++ b/pkgs/by-name/cu/curlWithGnuTls/package.nix
@@ -0,0 +1,17 @@
+{
+  curl,
+  ngtcp2-gnutls,
+  ...
+}@args:
+
+curl.override (
+  {
+    gnutlsSupport = true;
+    opensslSupport = false;
+    ngtcp2 = ngtcp2-gnutls;
+  }
+  // removeAttrs args [
+    "curl"
+    "ngtcp2-gnutls"
+  ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b859a3a7967a..9c0e34ae28c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1891,12 +1891,6 @@ with pkgs;
   # TODO: move to alias
   cudatoolkit = cudaPackages.cudatoolkit;
 
-  curlWithGnuTls = curl.override {
-    gnutlsSupport = true;
-    opensslSupport = false;
-    ngtcp2 = ngtcp2-gnutls;
-  };
-
   dconf2nix = callPackage ../development/tools/haskell/dconf2nix { };
 
   inherit (callPackages ../applications/networking/p2p/deluge { })
