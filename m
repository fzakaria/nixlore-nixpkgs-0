From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.onnxruntime: add openvino support
Date: Wed, 03 Jun 2026 20:03:51 +0000
Message-ID: <527714.patch.a175b672b682@nixpkgs.nixlore.dev>
In-Reply-To: <527714@nixpkgs.nixlore.dev>
References: <527714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527714/commits/a175b672b6829cda06c66b3c028807424fe52c8e
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxruntime/default.nix | 2 ++
 pkgs/top-level/python-packages.nix                      | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 6d52ed8ca512..250bea6c2290 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -10,6 +10,7 @@
   re2,
 
   # dependencies
+  openvino,
   coloredlogs,
   numpy,
   packaging,
@@ -76,6 +77,7 @@ buildPythonPackage {
     ++ lib.optionals onnxruntime.passthru.ncclSupport [
       nccl # libnccl.so.XX
     ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ openvino ]
   );
 
   dependencies = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e4d095655c1..dd384f1b3452 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11835,6 +11835,7 @@ self: super: with self; {
       python3Packages = self;
       pythonSupport = true;
     };
+    inherit (pkgs) openvino;
   };
 
   onnxruntime-tools = callPackage ../development/python-modules/onnxruntime-tools { };
