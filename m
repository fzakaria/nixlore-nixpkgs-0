From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.dicomweb-client: unbreak by patching for pillow 13 compatibility
Date: Fri, 27 Nov 2026 18:32:36 +0000
Message-ID: <594301.patch.145e007d8f78@nixpkgs.nixlore.dev>
In-Reply-To: <594301@nixpkgs.nixlore.dev>
References: <594301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594301/commits/145e007d8f784f0de3a7d01b79ab95f2b149af18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 451fec591d834f69125d282bb2ac3ce3c7c24da1)
---
 .../python-modules/dicomweb-client/default.nix         | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/dicomweb-client/default.nix b/pkgs/development/python-modules/dicomweb-client/default.nix
index 6720284576a5..97aef53b8737 100644
--- a/pkgs/development/python-modules/dicomweb-client/default.nix
+++ b/pkgs/development/python-modules/dicomweb-client/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   hatchling,
   uv-dynamic-versioning,
   pytestCheckHook,
@@ -25,6 +26,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-zFOnj8rzr2MUqcRFv9j7gXQHi9I7HwCmS1oNOKIkS5k=";
   };
 
+  patches = [
+    # https://github.com/ImagingDataCommons/dicomweb-client/pull/131
+    (fetchpatch2 {
+      name = "pillow-13-compat";
+      url = "https://github.com/ImagingDataCommons/dicomweb-client/commit/b442dc9d65bdf99a4d0c7969ccbcd8dd21df52d6.patch";
+      hash = "sha256-JV9QOO1mQQ8FvVdB7bav+Fqcu3GZSHkiH/eVoAJLSoY=";
+    })
+  ];
+
   build-system = [
     hatchling
     uv-dynamic-versioning
