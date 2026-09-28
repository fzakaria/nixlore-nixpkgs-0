From: "iridiae" <264424593+iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] giac: adapt to pari 2.19
Date: Mon, 28 Sep 2026 21:46:17 +0000
Message-ID: <568034.patch.6a8269326321@nixpkgs.nixlore.dev>
In-Reply-To: <568034@nixpkgs.nixlore.dev>
References: <568034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568034/commits/6a8269326321581578cef7ddeb3d277dc0ac73fd
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/giac/package.nix                 |  1 +
 pkgs/by-name/gi/giac/patch_name_collisions.patch | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/gi/giac/patch_name_collisions.patch

diff --git a/pkgs/by-name/gi/giac/package.nix b/pkgs/by-name/gi/giac/package.nix
index 82a80810c255..537ccd9aba0c 100644
--- a/pkgs/by-name/gi/giac/package.nix
+++ b/pkgs/by-name/gi/giac/package.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./fix-fltk-guard.patch
+    ./patch_name_collisions.patch
 
     (fetchpatch {
       name = "pari_2_15.patch";
diff --git a/pkgs/by-name/gi/giac/patch_name_collisions.patch b/pkgs/by-name/gi/giac/patch_name_collisions.patch
new file mode 100644
index 000000000000..c30fc56bbaa6
--- /dev/null
+++ b/pkgs/by-name/gi/giac/patch_name_collisions.patch
@@ -0,0 +1,12 @@
+--- a/src/optimization.cc
++++ b/src/optimization.cc
+@@ -1271,7 +1271,7 @@
+     vector<ulong> sets(comb(n,m).val);
+     int i=0;
+     for (ulong k=1;k<N;++k) {
+-        bitset<32> b(k);
++        std::bitset<32> b(k);
+         if (b.count()==(size_t)m)
+             sets[i++]=k;
+     }
+
