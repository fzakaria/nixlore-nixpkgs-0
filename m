From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imapfilter: move to pkgs/by-name
Date: Mon, 16 Mar 2026 09:39:14 +0000
Message-ID: <500345.patch.a72d0baad6ee@nixpkgs.nixlore.dev>
In-Reply-To: <500345@nixpkgs.nixlore.dev>
References: <500345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500345/commits/a72d0baad6ee19a34ffc9cf9b1cdda925c3df7c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/imapfilter.nix     | 39 -------------------
 pkgs/by-name/im/imapfilter/package.nix        | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 39 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/networking/mailreaders/imapfilter.nix
 create mode 100644 pkgs/by-name/im/imapfilter/package.nix

diff --git a/pkgs/applications/networking/mailreaders/imapfilter.nix b/pkgs/applications/networking/mailreaders/imapfilter.nix
deleted file mode 100644
index cbe340c0d1de..000000000000
--- a/pkgs/applications/networking/mailreaders/imapfilter.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openssl,
-  lua,
-  pcre2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "imapfilter";
-  version = "2.8.5";
-
-  src = fetchFromGitHub {
-    owner = "lefcha";
-    repo = "imapfilter";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-EiYVkEyOrgX2WwWzFyQcuVheYZs1s3CGl01fMwtXBog=";
-  };
-  makeFlags = [
-    "SSLCAFILE=/etc/ssl/certs/ca-bundle.crt"
-    "PREFIX=$(out)"
-  ];
-
-  buildInputs = [
-    openssl
-    pcre2
-    lua
-  ];
-
-  meta = {
-    homepage = "https://github.com/lefcha/imapfilter";
-    description = "Mail filtering utility";
-    mainProgram = "imapfilter";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-})
diff --git a/pkgs/by-name/im/imapfilter/package.nix b/pkgs/by-name/im/imapfilter/package.nix
new file mode 100644
index 000000000000..cbe340c0d1de
--- /dev/null
+++ b/pkgs/by-name/im/imapfilter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+  lua,
+  pcre2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "imapfilter";
+  version = "2.8.5";
+
+  src = fetchFromGitHub {
+    owner = "lefcha";
+    repo = "imapfilter";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-EiYVkEyOrgX2WwWzFyQcuVheYZs1s3CGl01fMwtXBog=";
+  };
+  makeFlags = [
+    "SSLCAFILE=/etc/ssl/certs/ca-bundle.crt"
+    "PREFIX=$(out)"
+  ];
+
+  buildInputs = [
+    openssl
+    pcre2
+    lua
+  ];
+
+  meta = {
+    homepage = "https://github.com/lefcha/imapfilter";
+    description = "Mail filtering utility";
+    mainProgram = "imapfilter";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 223949269fe7..7a78ee9f111e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10194,10 +10194,6 @@ with pkgs;
 
   taxi-cli = with python3Packages; toPythonApplication taxi;
 
-  imapfilter = callPackage ../applications/networking/mailreaders/imapfilter.nix {
-    lua = lua5;
-  };
-
   mupdf-headless = mupdf.override {
     enableX11 = false;
     enableGL = false;
