From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] curl: move to pkgs/by-name
Date: Fri, 07 Aug 2026 19:33:46 +0000
Message-ID: <550289.patch.c16267214065@nixpkgs.nixlore.dev>
In-Reply-To: <550289@nixpkgs.nixlore.dev>
References: <550289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550289/commits/c16267214065343178888e78d32d906443651390
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curl/package.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix  |  8 --------
 2 files changed, 15 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/cu/curl/package.nix

diff --git a/pkgs/by-name/cu/curl/package.nix b/pkgs/by-name/cu/curl/package.nix
new file mode 100644
index 000000000000..b7fbccd9b1b4
--- /dev/null
+++ b/pkgs/by-name/cu/curl/package.nix
@@ -0,0 +1,15 @@
+{
+  curlMinimal,
+  ...
+}@args:
+
+curlMinimal.override (
+  {
+    brotliSupport = true;
+    http3Support = true;
+    idnSupport = true;
+    pslSupport = true;
+    zstdSupport = true;
+  }
+  // removeAttrs args [ "curlMinimal" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f401dca1c03c..a9ca2bd3da7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1899,14 +1899,6 @@ with pkgs;
     websocketSupport = true;
   };
 
-  curl = curlMinimal.override {
-    idnSupport = true;
-    pslSupport = true;
-    zstdSupport = true;
-    http3Support = true;
-    brotliSupport = true;
-  };
-
   curlWithGnuTls = curl.override {
     gnutlsSupport = true;
     opensslSupport = false;
