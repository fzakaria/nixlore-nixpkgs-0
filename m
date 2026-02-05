From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] minimal-bootstrap.coreutils-musl: fix build on aarch64-linux
Date: Thu, 05 Feb 2026 19:39:57 +0000
Message-ID: <487398.patch.c675f76fc78c@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/c675f76fc78c7a1383d557f3a91476a390f9e726
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
index 80418bbb3ce0..102e9872d306 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
@@ -39,6 +39,11 @@ let
     # depends on linux/version.h, which is not present at this stage
     "gl_cv_func_copy_file_range=no"
     "gl_cv_onwards_func_copy_file_range=no"
+
+    # tcc handles linking poorly and can't deal with linking strtold without
+    # linking memmove etc.
+    # So we bypass this test.
+    "ac_cv_func_strtold=yes"
   ];
 in
 bash.runCommand "${pname}-${version}"
