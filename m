From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] minimal-bootstrap.coreutils-musl: Fix build
Date: Sun, 05 Oct 2025 00:56:01 +0000
Message-ID: <448701.patch.2d7ae75a423a@nixpkgs.nixlore.dev>
In-Reply-To: <448701@nixpkgs.nixlore.dev>
References: <448701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448701/commits/2d7ae75a423a611fd0f483de7edc499989c4dd99
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable chdir_long support since even though the symbol exists, it can't
be found, which causes build errors.
---
 pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
index 3606e378c27b..11778bb35833 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
@@ -28,7 +28,10 @@ let
     # musl 1.1.x doesn't use 64bit time_t
     "--disable-year2038"
     # libstdbuf.so fails in static builds
-    "--enable-no-install-program=stdbuf"
+    "--enable-no-install-program=stdbuf,arch,coreutils,hostname"
+    # Disable PATH_MAX for better reproducibility
+    "gl_cv_func_getcwd_path_max=\"no, but it is partly working\""
+    "gl_cv_have_unlimited_file_name_length=no"
   ];
 in
 bash.runCommand "${pname}-${version}"
@@ -68,6 +71,7 @@ bash.runCommand "${pname}-${version}"
     # Configure
     export CC="tcc -B ${tinycc.libs}/lib"
     export LD=tcc
+    export LDFLAGS="-L ./lib"
     bash ./configure ${lib.concatStringsSep " " configureFlags}
 
     # Build
