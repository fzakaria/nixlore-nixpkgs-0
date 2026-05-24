From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dissect-hypervisor: fix build with python 3.13.13
Date: Sun, 24 May 2026 02:57:49 +0000
Message-ID: <523525.patch.25cc5927e675@nixpkgs.nixlore.dev>
In-Reply-To: <523525@nixpkgs.nixlore.dev>
References: <523525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523525/commits/25cc5927e6750ffcaf8edfbce25b0b2ef2dd8662
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dissect-hypervisor/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/dissect-hypervisor/default.nix b/pkgs/development/python-modules/dissect-hypervisor/default.nix
index 92784742b202..4f56b58b0624 100644
--- a/pkgs/development/python-modules/dissect-hypervisor/default.nix
+++ b/pkgs/development/python-modules/dissect-hypervisor/default.nix
@@ -5,6 +5,7 @@
   dissect-cstruct,
   dissect-util,
   fetchFromGitHub,
+  fetchpatch2,
   pycryptodome,
   pytestCheckHook,
   setuptools,
@@ -23,6 +24,20 @@ buildPythonPackage rec {
     hash = "sha256-/b/7u3b0G3XRqXxjyhHn5dYzueQOPoacYGeDYv21I0w=";
   };
 
+  patches = [
+    # Fix vmtar compat with python 3.13.13+ tarfile refactor.
+    (fetchpatch2 {
+      url = "https://github.com/fox-it/dissect.hypervisor/commit/8baa8f6ac1ae9a7cfd99095472d9f8e933d290f5.patch?full_index=1";
+      excludes = [ "tests/util/test_vmtar.py" ];
+      hash = "sha256-Ot0rV1j+yQrXi7v1ARX+Pamnbr+/Q7T1YidY80QdgDo=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/util/test_vmtar.py \
+      --replace-fail '"test/file1",' '"test", "test/file1",'
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
