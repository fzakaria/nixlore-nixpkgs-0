From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sslscan: migrate to by-name
Date: Sat, 30 May 2026 19:08:01 +0000
Message-ID: <526087.patch.4d4c5042dda0@nixpkgs.nixlore.dev>
In-Reply-To: <526087@nixpkgs.nixlore.dev>
References: <526087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526087/commits/4d4c5042dda0920ad212f326052ce3b3c6e2595d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslscan/package.nix     | 38 +++++++++++++++++++++++++
 pkgs/tools/security/sslscan/default.nix | 36 -----------------------
 pkgs/top-level/all-packages.nix         |  4 ---
 3 files changed, 38 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/ss/sslscan/package.nix
 delete mode 100644 pkgs/tools/security/sslscan/default.nix

diff --git a/pkgs/by-name/ss/sslscan/package.nix b/pkgs/by-name/ss/sslscan/package.nix
new file mode 100644
index 000000000000..922d5c658483
--- /dev/null
+++ b/pkgs/by-name/ss/sslscan/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sslscan";
+  version = "2.2.2";
+
+  src = fetchFromGitHub {
+    owner = "rbsec";
+    repo = "sslscan";
+    tag = finalAttrs.version;
+    hash = "sha256-qrd0NJS7M3nKFpAOpd8raGLrMj6PixTqiuus25lv+PA=";
+  };
+
+  buildInputs = [
+    (openssl.override { withZlib = true; })
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  meta = {
+    description = "Tests SSL/TLS services and discover supported cipher suites";
+    mainProgram = "sslscan";
+    homepage = "https://github.com/rbsec/sslscan";
+    changelog = "https://github.com/rbsec/sslscan/blob/${finalAttrs.version}/Changelog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      fpletz
+    ];
+  };
+})
diff --git a/pkgs/tools/security/sslscan/default.nix b/pkgs/tools/security/sslscan/default.nix
deleted file mode 100644
index 109b7ae7f021..000000000000
--- a/pkgs/tools/security/sslscan/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openssl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sslscan";
-  version = "2.2.2";
-
-  src = fetchFromGitHub {
-    owner = "rbsec";
-    repo = "sslscan";
-    tag = finalAttrs.version;
-    hash = "sha256-qrd0NJS7M3nKFpAOpd8raGLrMj6PixTqiuus25lv+PA=";
-  };
-
-  buildInputs = [ openssl ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  meta = {
-    description = "Tests SSL/TLS services and discover supported cipher suites";
-    mainProgram = "sslscan";
-    homepage = "https://github.com/rbsec/sslscan";
-    changelog = "https://github.com/rbsec/sslscan/blob/${finalAttrs.version}/Changelog";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      fpletz
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79f255ec1773..bd2471dae430 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2904,10 +2904,6 @@ with pkgs;
 
   strip-nondeterminism = perlPackages.strip-nondeterminism;
 
-  sslscan = callPackage ../tools/security/sslscan {
-    openssl = openssl.override { withZlib = true; };
-  };
-
   staticjinja = with python3.pkgs; toPythonApplication staticjinja;
 
   stoken = callPackage ../tools/security/stoken (config.stoken or { });
