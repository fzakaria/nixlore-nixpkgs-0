From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.construct-classes: fix build with uv_build 0.9.0
Date: Tue, 07 Oct 2025 16:57:16 +0000
Message-ID: <449568.patch.1cb13614d99a@nixpkgs.nixlore.dev>
In-Reply-To: <449568@nixpkgs.nixlore.dev>
References: <449568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449568/commits/1cb13614d99aa6f75870486446a63f33967c9160
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/construct-classes/default.nix         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/construct-classes/default.nix b/pkgs/development/python-modules/construct-classes/default.nix
index 189729fb9bd7..bcfa798f614d 100644
--- a/pkgs/development/python-modules/construct-classes/default.nix
+++ b/pkgs/development/python-modules/construct-classes/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   construct,
   fetchFromGitHub,
+  fetchpatch2,
   pytestCheckHook,
   uv-build,
 }:
@@ -19,6 +20,14 @@ buildPythonPackage rec {
     hash = "sha256-goOQMt/nVjWXYltpnKHtJaLOhR+gRTmtoUh7zVb7go4=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "uv-build.patch";
+      url = "https://github.com/matejcik/construct-classes/commit/d1ecacc0cf5cb332ffe6ed85ce9dfc552f77231f.patch?full_index=1";
+      hash = "sha256-VeifL8bER0mIRNXKTA+/cje8AxWJKg/q8ipmf3gTeiw=";
+    })
+  ];
+
   build-system = [ uv-build ];
 
   dependencies = [ construct ];
