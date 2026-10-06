From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinocchio: fix build with gcc 16
Date: Tue, 06 Oct 2026 04:57:08 +0000
Message-ID: <570749.patch.98c93312090e@nixpkgs.nixlore.dev>
In-Reply-To: <570749@nixpkgs.nixlore.dev>
References: <570749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570749/commits/98c93312090e308e9716caa39f544b7143af75fc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-recursive-constraint-data-comparison.patch    | 11 +++++++++++
 pkgs/by-name/pi/pinocchio/package.nix                 |  5 +++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/pi/pinocchio/fix-recursive-constraint-data-comparison.patch

diff --git a/pkgs/by-name/pi/pinocchio/fix-recursive-constraint-data-comparison.patch b/pkgs/by-name/pi/pinocchio/fix-recursive-constraint-data-comparison.patch
new file mode 100644
index 000000000000..6f0d84945a03
--- /dev/null
+++ b/pkgs/by-name/pi/pinocchio/fix-recursive-constraint-data-comparison.patch
@@ -0,0 +1,11 @@
+--- a/include/pinocchio/src/constraints/constraint-data-generic.hxx
++++ b/include/pinocchio/src/constraints/constraint-data-generic.hxx
+@@ -151,7 +151,7 @@
+     const ConstraintDataBase<ConstraintDataDerived> & data1,
+     const ConstraintDataTpl<Scalar, Options, ConstraintCollectionTpl> & data2)
+   {
+-    return data2 == data1.derived();
++    return data2 == ConstraintDataTpl<Scalar, Options, ConstraintCollectionTpl>(data1.derived());
+   }
+ 
+ } // namespace pinocchio
diff --git a/pkgs/by-name/pi/pinocchio/package.nix b/pkgs/by-name/pi/pinocchio/package.nix
index b8bb584e7b1b..b16327562362 100644
--- a/pkgs/by-name/pi/pinocchio/package.nix
+++ b/pkgs/by-name/pi/pinocchio/package.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wWuW58okWARbF/nonybw3DbGY4hrHDiEsdjiF6RoaVc=";
   };
 
+  patches = [
+    # gcc 16: C++20 reversed operator== recurses forever
+    ./fix-recursive-constraint-data-comparison.patch
+  ];
+
   outputs = [
     "out"
     "doc"
