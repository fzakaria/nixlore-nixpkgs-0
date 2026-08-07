From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] curlFull: move to pkgs/by-name
Date: Fri, 07 Aug 2026 19:33:47 +0000
Message-ID: <550289.patch.4e815b33a189@nixpkgs.nixlore.dev>
In-Reply-To: <550289@nixpkgs.nixlore.dev>
References: <550289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550289/commits/4e815b33a18932aa5478be1c321b7ef7c05bfb54
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlFull/package.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix      |  8 --------
 2 files changed, 14 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/cu/curlFull/package.nix

diff --git a/pkgs/by-name/cu/curlFull/package.nix b/pkgs/by-name/cu/curlFull/package.nix
new file mode 100644
index 000000000000..f2d8dcb8f7b9
--- /dev/null
+++ b/pkgs/by-name/cu/curlFull/package.nix
@@ -0,0 +1,14 @@
+{
+  curl,
+  ...
+}@args:
+
+curl.override (
+  {
+    ldapSupport = true;
+    gsaslSupport = true;
+    rtmpSupport = true;
+    websocketSupport = true;
+  }
+  // removeAttrs args [ "curl" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9ca2bd3da7f..b859a3a7967a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1891,14 +1891,6 @@ with pkgs;
   # TODO: move to alias
   cudatoolkit = cudaPackages.cudatoolkit;
 
-  curlFull = curl.override {
-    ldapSupport = true;
-    gsaslSupport = true;
-    rtmpSupport = true;
-    pslSupport = true;
-    websocketSupport = true;
-  };
-
   curlWithGnuTls = curl.override {
     gnutlsSupport = true;
     opensslSupport = false;
