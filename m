From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] sslscan: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:24 +0000
Message-ID: <514031.patch.76f1cf127f7c@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/76f1cf127f7c3889ecde16ebcaf78abfe04e871f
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
index 000000000000..50184a3ffd3d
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
+stdenv.mkDerivation rec {
+  pname = "sslscan";
+  version = "2.2.2";
+
+  src = fetchFromGitHub {
+    owner = "rbsec";
+    repo = "sslscan";
+    tag = version;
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
+    changelog = "https://github.com/rbsec/sslscan/blob/${version}/Changelog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      fpletz
+    ];
+  };
+}
diff --git a/pkgs/tools/security/sslscan/default.nix b/pkgs/tools/security/sslscan/default.nix
deleted file mode 100644
index cbd08a4441db..000000000000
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
-stdenv.mkDerivation rec {
-  pname = "sslscan";
-  version = "2.2.2";
-
-  src = fetchFromGitHub {
-    owner = "rbsec";
-    repo = "sslscan";
-    tag = version;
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
-    changelog = "https://github.com/rbsec/sslscan/blob/${version}/Changelog";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      fpletz
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a950cf2509d..5f84e846f418 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3109,10 +3109,6 @@ with pkgs;
     python3Packages.callPackage ../applications/science/robotics/sumorobot-manager
       { };
 
-  sslscan = callPackage ../tools/security/sslscan {
-    openssl = openssl.override { withZlib = true; };
-  };
-
   staticjinja = with python3.pkgs; toPythonApplication staticjinja;
 
   stoken = callPackage ../tools/security/stoken (config.stoken or { });
