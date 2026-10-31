From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] libtommath: expose mp_set_double on darwin
Date: Sat, 31 Oct 2026 14:36:51 +0000
Message-ID: <581424.patch.8af7e0b4c58b@nixpkgs.nixlore.dev>
In-Reply-To: <581424@nixpkgs.nixlore.dev>
References: <581424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581424/commits/8af7e0b4c58bfb7dc1fd7cf2f1fd6964de2976de
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fffd9ef94f1c51633e78752fbf404e640df4f0f4)
---
 .../li/libtommath/force_mp_set_double.patch        | 14 ++++++++++++++
 pkgs/by-name/li/libtommath/package.nix             |  4 ++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/li/libtommath/force_mp_set_double.patch

diff --git a/pkgs/by-name/li/libtommath/force_mp_set_double.patch b/pkgs/by-name/li/libtommath/force_mp_set_double.patch
new file mode 100644
index 000000000000..1517ca46dcd7
--- /dev/null
+++ b/pkgs/by-name/li/libtommath/force_mp_set_double.patch
@@ -0,0 +1,14 @@
+diff --git a/bn_mp_set_double.c b/bn_mp_set_double.c
+index a42fc70..4a13539 100644
+--- a/bn_mp_set_double.c
++++ b/bn_mp_set_double.c
+@@ -3,7 +3,8 @@
+ /* LibTomMath, multiple-precision integer library -- Tom St Denis */
+ /* SPDX-License-Identifier: Unlicense */
+ 
+-#if defined(__STDC_IEC_559__) || defined(__GCC_IEC_559)
++#if defined(__STDC_IEC_559__) || defined(__GCC_IEC_559) || \
++     (defined(__APPLE__) && defined(__aarch64__))
+ mp_err mp_set_double(mp_int *a, double b)
+ {
+    uint64_t frac;
diff --git a/pkgs/by-name/li/libtommath/package.nix b/pkgs/by-name/li/libtommath/package.nix
index 52580ffa819e..af133212172d 100644
--- a/pkgs/by-name/li/libtommath/package.nix
+++ b/pkgs/by-name/li/libtommath/package.nix
@@ -14,6 +14,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-KWJy2TQ1mRMI63NgdgDANLVYgHoH6CnnURQuZcz6nQg=";
   };
 
+  patches = [
+    ./force_mp_set_double.patch
+  ];
+
   postPatch = ''
     substituteInPlace makefile.shared \
       --replace-fail glibtool libtool \
