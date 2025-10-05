From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oneDNN_2: fix CMake 4 build
Date: Sun, 05 Oct 2025 22:31:54 +0000
Message-ID: <448964.patch.f315061d3a16@nixpkgs.nixlore.dev>
In-Reply-To: <448964@nixpkgs.nixlore.dev>
References: <448964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448964/commits/f315061d3a16fedb5732ddcf512d99075ec83bc3
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneDNN_2/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/on/oneDNN_2/package.nix b/pkgs/by-name/on/oneDNN_2/package.nix
index 55b27d281eb6..adbb3720c2f5 100644
--- a/pkgs/by-name/on/oneDNN_2/package.nix
+++ b/pkgs/by-name/on/oneDNN_2/package.nix
@@ -8,6 +8,8 @@
 # This was originally called mkl-dnn, then it was renamed to dnnl, and it has
 # just recently been renamed again to oneDNN. See here for details:
 # https://github.com/oneapi-src/oneDNN#oneapi-deep-neural-network-library-onednn
+# oneDNN_2 is currently only consumed by rocmPackages.migraphx and likely
+# to be dropped once migraphx can migrate to 3
 stdenv.mkDerivation (finalAttrs: {
   pname = "oneDNN";
   version = "2.7.5";
@@ -19,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-oMPBORAdL2rk2ewyUrInYVHYBRvuvNX4p4rwykO3Rhs=";
   };
 
+  # Substituting for CMake 4 compat.
+  # There's an upstream patch in v3 which does not cleanly apply.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.12)" \
+      "cmake_minimum_required(VERSION 2.8.12...3.13)"
+  '';
+
   outputs = [
     "out"
     "dev"
