From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] sl-pgp: init at 0.1.1
Date: Sat, 02 May 2026 16:41:40 +0000
Message-ID: <515907.patch.0c2744ee59c2@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/0c2744ee59c27cf813ca01f1e10f6c2aa4f8a3c8
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../python-modules/sl-pgp/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 19 +++++--
 2 files changed, 65 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/sl-pgp/default.nix

diff --git a/pkgs/development/python-modules/sl-pgp/default.nix b/pkgs/development/python-modules/sl-pgp/default.nix
new file mode 100644
index 000000000000..85c2121da16d
--- /dev/null
+++ b/pkgs/development/python-modules/sl-pgp/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+  stdenv,
+}:
+
+let
+  wheels = {
+    x86_64-linux = {
+      platform = "manylinux_2_31_x86_64";
+      hash = "sha256-HNpdGVM4jSVkHgOD9twGMKQvIiVqodqer7mXmQm3HRc=";
+    };
+    aarch64-linux = {
+      platform = "manylinux_2_31_aarch64";
+      hash = "sha256-q66fWNovtygbE8NJvGDP01mIUCIMmrcEeOTrZCOGOtw=";
+    };
+    aarch64-darwin = {
+      platform = "macosx_11_0_arm64";
+      hash = "sha256-Fv5x4lzqgFerzF9BEaaNMd6aIR1Icg7HrWfdQe7chiQ=";
+    };
+  };
+
+  wheel = wheels.${stdenv.hostPlatform.system};
+
+in
+buildPythonPackage (finalAttrs: {
+  pname = "sl-pgp";
+  version = "0.1.1";
+  format = "wheel";
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/simple-login/sl-pgp-rs/releases/download/${finalAttrs.version}/sl_pgp-${finalAttrs.version}-cp310-abi3-${wheel.platform}.whl";
+    inherit (wheel) hash;
+  };
+
+  pythonImportsCheck = [ "sl_pgp" ];
+
+  meta = {
+    description = "Rust-backed PGP operations for SimpleLogin";
+    homepage = "https://github.com/simple-login/sl-pgp-rs";
+    changelog = "https://github.com/simple-login/sl-pgp-rs/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = builtins.attrNames wheels;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 328a42c4158c..3ae7303683df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -558,7 +558,6 @@ self: super: with self; {
 
   aiosmtpd = callPackage ../development/python-modules/aiosmtpd { };
 
-  aiospamc = callPackage ../development/python-modules/aiospamc { };
   aiosmtplib = callPackage ../development/python-modules/aiosmtplib { };
 
   aiosolaredge = callPackage ../development/python-modules/aiosolaredge { };
@@ -569,6 +568,8 @@ self: super: with self; {
 
   aiosonos = callPackage ../development/python-modules/aiosonos { };
 
+  aiospamc = callPackage ../development/python-modules/aiospamc { };
+
   aiospinel = callPackage ../development/python-modules/aiospinel { };
 
   aiosql = callPackage ../development/python-modules/aiosql { };
@@ -6266,9 +6267,13 @@ self: super: with self; {
 
   flask-cors = callPackage ../development/python-modules/flask-cors { };
 
+  flask-dance = callPackage ../development/python-modules/flask-dance { };
+
   flask-debugtoolbar = callPackage ../development/python-modules/flask-debugtoolbar { };
 
-  flask-debugtoolbar-sqlalchemy = callPackage ../development/python-modules/flask-debugtoolbar-sqlalchemy { };  flask-dance = callPackage ../development/python-modules/flask-dance { };
+  flask-debugtoolbar-sqlalchemy =
+    callPackage ../development/python-modules/flask-debugtoolbar-sqlalchemy
+      { };
 
   flask-dramatiq = callPackage ../development/python-modules/flask-dramatiq { };
 
@@ -6309,6 +6314,7 @@ self: super: with self; {
   flask-principal = callPackage ../development/python-modules/flask-principal { };
 
   flask-profiler = callPackage ../development/python-modules/flask-profiler { };
+
   flask-pymongo = callPackage ../development/python-modules/flask-pymongo { };
 
   flask-restful = callPackage ../development/python-modules/flask-restful { };
@@ -16078,6 +16084,7 @@ self: super: with self; {
   pyre-extensions = callPackage ../development/python-modules/pyre-extensions { };
 
   pyre2 = callPackage ../development/python-modules/pyre2 { };
+
   pyreadstat = callPackage ../development/python-modules/pyreadstat { };
 
   pyrealsense2 = toPythonModule (
@@ -19272,6 +19279,8 @@ self: super: with self; {
     inherit (pkgs) libpcap;
   };
 
+  sl-pgp = callPackage ../development/python-modules/sl-pgp { };
+
   slack-bolt = callPackage ../development/python-modules/slack-bolt { };
 
   slack-sdk = callPackage ../development/python-modules/slack-sdk { };
@@ -22557,11 +22566,12 @@ self: super: with self; {
 
   watchgod = callPackage ../development/python-modules/watchgod { };
 
+  watchtower = callPackage ../development/python-modules/watchtower { };
+
   waterfurnace = callPackage ../development/python-modules/waterfurnace { };
 
   watergate-local-api = callPackage ../development/python-modules/watergate-local-api { };
 
-  watchtower = callPackage ../development/python-modules/watchtower { };
   watermark = callPackage ../development/python-modules/watermark { };
 
   wavedrom = callPackage ../development/python-modules/wavedrom { };
@@ -22981,11 +22991,12 @@ self: super: with self; {
 
   xxhash = callPackage ../development/python-modules/xxhash { };
 
-  yacron = callPackage ../development/python-modules/yacron { };
   xyzservices = callPackage ../development/python-modules/xyzservices { };
 
   yabadaba = callPackage ../development/python-modules/yabadaba { };
 
+  yacron = callPackage ../development/python-modules/yacron { };
+
   yacs = callPackage ../development/python-modules/yacs { };
 
   yagrc = callPackage ../development/python-modules/yagrc { };
