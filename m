From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] llpp: fix build with mupdf 1.26
Date: Mon, 22 Dec 2025 03:01:10 +0000
Message-ID: <473151.patch.8bacd9325723@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/8bacd9325723efcc545c4ab020966967afd4c7b2
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a7c5c695c84a417d76e6c7d2dcfafcb5b63594a)
---
 pkgs/by-name/ll/llpp/mupdf-1.26.patch | 25 +++++++++++++++++++++++++
 pkgs/by-name/ll/llpp/package.nix      |  5 +++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ll/llpp/mupdf-1.26.patch

diff --git a/pkgs/by-name/ll/llpp/mupdf-1.26.patch b/pkgs/by-name/ll/llpp/mupdf-1.26.patch
new file mode 100644
index 000000000000..790fa0c1d971
--- /dev/null
+++ b/pkgs/by-name/ll/llpp/mupdf-1.26.patch
@@ -0,0 +1,25 @@
+From 3795c48b607f4fe98062e5a4a19310899398be42 Mon Sep 17 00:00:00 2001
+From: Florian Stecker <oss@florianstecker.net>
+Date: Thu, 12 Jun 2025 23:47:31 -0400
+Subject: [PATCH] Compatibility with libmupdf 1.26
+
+---
+ link.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/link.c b/link.c
+index ff635b2..9134726 100644
+--- a/link.c
++++ b/link.c
+@@ -2560,8 +2560,8 @@ ML (getfileannot (value ptr_v, value n_v))
+     pdf_obj *fs = pdf_dict_get (state.ctx,
+                                 pdf_annot_obj (state.ctx, slink->u.annot),
+                                 PDF_NAME (FS));
+-    pdf_embedded_file_params file_params;
+-    pdf_get_embedded_file_params (state.ctx, fs, &file_params);
+-    ret_v = caml_copy_string (file_params.filename);
++    pdf_filespec_params params;
++    pdf_get_filespec_params (state.ctx, fs, &params);
++    ret_v = caml_copy_string (params.filename);
+ 
+     unlock (__func__);
diff --git a/pkgs/by-name/ll/llpp/package.nix b/pkgs/by-name/ll/llpp/package.nix
index 37c2e58533bd..f88f0028046a 100644
--- a/pkgs/by-name/ll/llpp/package.nix
+++ b/pkgs/by-name/ll/llpp/package.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-B/jKvBtBwMOErUVmGFGXXIT8FzMl1DFidfDCHIH41TU=";
   };
 
+  patches = [
+    # Compatibility with mupdf 1.26
+    ./mupdf-1.26.patch
+  ];
+
   postPatch = ''
     sed -i "2d;s/ver=.*/ver=${version}/" build.bash
   '';
