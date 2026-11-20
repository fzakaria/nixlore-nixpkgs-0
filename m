From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aligator: fix uninitialised nu in FiniteDifferenceHelper
Date: Fri, 20 Nov 2026 21:45:03 +0000
Message-ID: <591018.patch.b438fd301dfb@nixpkgs.nixlore.dev>
In-Reply-To: <591018@nixpkgs.nixlore.dev>
References: <591018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591018/commits/b438fd301dfba7bc322c77a96b248ade43859d74
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../fix-finite-difference-uninitialized-nu.patch       | 10 ++++++++++
 pkgs/by-name/al/aligator/package.nix                   |  5 +++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/al/aligator/fix-finite-difference-uninitialized-nu.patch

diff --git a/pkgs/by-name/al/aligator/fix-finite-difference-uninitialized-nu.patch b/pkgs/by-name/al/aligator/fix-finite-difference-uninitialized-nu.patch
new file mode 100644
index 000000000000..1403159ec22a
--- /dev/null
+++ b/pkgs/by-name/al/aligator/fix-finite-difference-uninitialized-nu.patch
@@ -0,0 +1,10 @@
+--- a/include/aligator/modelling/autodiff/finite-difference.hpp
++++ b/include/aligator/modelling/autodiff/finite-difference.hpp
+@@ -117,6 +117,7 @@
+       , func_(std::move(func))
+       , fd_eps(fd_eps)
+       , nx1(space->nx())
++      , nu(func_->nu)
+       , nx2(space->nx()) {}
+ 
+   template <typename U = Base,
diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index d58e34e3d1b0..c71ee6cbf41d 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -31,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OeLeNXLPUDs907DHDOUE3r0G39e+nxF7HTSQjXYEryE=";
   };
 
+  patches = [
+    # FiniteDifferenceHelper sizes a vector with a member that is never initialised
+    ./fix-finite-difference-uninitialized-nu.patch
+  ];
+
   outputs = [
     "doc"
     "out"
