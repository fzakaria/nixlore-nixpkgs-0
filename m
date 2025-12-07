From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/44] grub: fix building with gcc-15
Date: Sun, 07 Dec 2025 02:39:32 +0000
Message-ID: <468593.patch.a28b8238a0b4@nixpkgs.nixlore.dev>
In-Reply-To: <468593@nixpkgs.nixlore.dev>
References: <468593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468593/commits/a28b8238a0b420a200dbb55d71aea6826003ad04
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
index 68f3921354a1..e4383f27b795 100644
--- a/pkgs/tools/misc/grub/default.nix
+++ b/pkgs/tools/misc/grub/default.nix
@@ -510,6 +510,24 @@ stdenv.mkDerivation rec {
       url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=c448f511e74cb7c776b314fcb7943f98d3f22b6d";
       hash = "sha256-64gMhCEW0aYHt46crX/qN/3Hj8MgvWLazgQlVXqe8LE=";
     })
+    # Required to apply the GCC-15 patch
+    (fetchpatch {
+      name = "gnulib_Add_patch_to_allow_GRUB_w_GCC-15_compile_0_1.patch";
+      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=bba7dd7363402157034e9c94ee3d9ea82e37861d";
+      hash = "sha256-KO9rE/9xRkIGi/Y6jv1gVPiAJZUejwaUW6kIWthPUhw=";
+    })
+    # Required to apply the GCC-11 patch
+    (fetchpatch {
+      name = "gnulib_Add_patch_to_allow_GRUB_w_GCC-15_compile_0_2.patch";
+      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=db506b3b83640ab166a782e1ca47c47836afddcd";
+      hash = "sha256-4ucCu+9OZ8NoicLF9hCgUpX4xgJk4Gzu6F3P4zl9J3U=";
+    })
+    # Required to build grub 2.12 with GCC 15
+    (fetchpatch {
+      name = "gnulib_Add_patch_to_allow_GRUB_w_GCC-15_compile_1_2.patch";
+      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=ac1512b872af8567b408518a7efa01607a0219ae";
+      hash = "sha256-deyp6Yatlgv86bYMt7WcWhKg8J6StDPUEy4UPHqJYIc=";
+    })
   ];
 
   postPatch =
