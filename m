From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sageWithDoc: import ipython 9.7 update patch
Date: Mon, 05 Jan 2026 13:31:13 +0000
Message-ID: <477151.patch.55e75c4f6758@nixpkgs.nixlore.dev>
In-Reply-To: <477151@nixpkgs.nixlore.dev>
References: <477151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477151/commits/55e75c4f67582197253563ea9ccc702d0bb219d6
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-src.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 89f8e4c25ab2..e810df08abcc 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -60,10 +60,10 @@ stdenv.mkDerivation rec {
     # a more conservative version of https://github.com/sagemath/sage/pull/37951
     ./patches/gap-element-crash.patch
 
-    # https://github.com/sagemath/sage/pull/40895, positively reviewed
+    # https://github.com/sagemath/sage/pull/40895, landed in 10.8.beta6
     (fetchpatch2 {
       name = "doctest-absolute-path.patch";
-      url = "https://github.com/sagemath/sage/commit/3de32dccd2e32e5452ca3adf5bd63cbacb64ba9d.patch?full_index=1";
+      url = "https://github.com/sagemath/sage/commit/3a5904d43f552bf63ed1eed9154f87b1f0de53fb.patch?full_index=1";
       hash = "sha256-rp+9d8Y6kifWzufE07GWU68txPn//w7uMn4LcpITaBs=";
     })
   ];
@@ -82,6 +82,13 @@ stdenv.mkDerivation rec {
       hash = "sha256-PZyOXRsgcsPvgceGGZXet5URJgWiIlCfFx8tvwpLk5A=";
       excludes = [ "src/doc/zh/constructions/rep_theory.rst" ];
     })
+
+    # https://github.com/sagemath/sage/pull/41141, landed in 10.8.beta9
+    (fetchpatch2 {
+      name = "ipython-9_7_0-unicode_to_str.patch";
+      url = "https://github.com/sagemath/sage/commit/fa00696112fde95e0c4241ad6063936200ce6f68.patch?full_index=1";
+      hash = "sha256-eFDpNu/2gcQATELmQ7/VzXI35xIzaVrD8bhhJ57e2gc=";
+    })
   ];
 
   patches = nixPatches ++ bugfixPatches ++ packageUpgradePatches;
