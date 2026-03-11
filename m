From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.construct-classes: fix build
Date: Wed, 11 Mar 2026 20:55:49 +0000
Message-ID: <499024.patch.9d068a789689@nixpkgs.nixlore.dev>
In-Reply-To: <499024@nixpkgs.nixlore.dev>
References: <499024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499024/commits/9d068a789689bca5e9325f0f5b1f26f6ee986da2
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/construct-classes/default.nix     | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/construct-classes/default.nix b/pkgs/development/python-modules/construct-classes/default.nix
index 364875e320cd..e10a7942d489 100644
--- a/pkgs/development/python-modules/construct-classes/default.nix
+++ b/pkgs/development/python-modules/construct-classes/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   construct,
   fetchFromGitHub,
-  fetchpatch2,
   pytestCheckHook,
   uv-build,
 }:
@@ -20,13 +19,10 @@ buildPythonPackage rec {
     hash = "sha256-goOQMt/nVjWXYltpnKHtJaLOhR+gRTmtoUh7zVb7go4=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "uv-build.patch";
-      url = "https://github.com/matejcik/construct-classes/commit/d1ecacc0cf5cb332ffe6ed85ce9dfc552f77231f.patch?full_index=1";
-      hash = "sha256-VeifL8bER0mIRNXKTA+/cje8AxWJKg/q8ipmf3gTeiw=";
-    })
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.13,<0.9.0" "uv_build>=0.8.13"
+  '';
 
   build-system = [ uv-build ];
 
