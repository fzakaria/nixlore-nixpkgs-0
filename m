From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mmcv: pin setuptools at 80 to work around pkg_resources error
Date: Sun, 19 Jul 2026 20:53:17 +0000
Message-ID: <543622.patch.1a3e988b8db3@nixpkgs.nixlore.dev>
In-Reply-To: <543622@nixpkgs.nixlore.dev>
References: <543622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543622/commits/1a3e988b8db35edc9116e837e11142307a67e4c8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmcv/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
index 86e79643b341..4bfbb8e3e8ae 100644
--- a/pkgs/development/python-modules/mmcv/default.nix
+++ b/pkgs/development/python-modules/mmcv/default.nix
@@ -12,6 +12,9 @@
   pybind11,
   torch,
 
+  # build-system
+  setuptools_80,
+
   # dependencies
   addict,
   mmengine,
@@ -80,6 +83,10 @@ buildPythonPackage (finalAttrs: {
     ]
   );
 
+  # https://github.com/open-mmlab/mmengine/issues/1616
+  # also applies here
+  build-system = [ setuptools_80 ];
+
   dependencies = [
     addict
     mmengine
