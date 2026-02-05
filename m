From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] minimal-bootstrap.bash: fix build on aarch64-linux
Date: Thu, 05 Feb 2026 19:39:56 +0000
Message-ID: <487398.patch.6592b8cab3fe@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/6592b8cab3fedc0bb370b70825668c19c2f7e5af
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index ed4518807879..e9a023d3370a 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -110,6 +110,12 @@ bootBash.runCommand "${pname}-${version}"
     # Configure
     export CC="tcc -B ${tinycc.libs}/lib"
     export AR="tcc -ar"
+
+    # tcc handles linking poorly and can't deal with linking strtod without
+    # linking memmove etc.
+    # So we bypass this test.
+    export ac_cv_func_strtod=yes
+
     export LD=tcc
     bash ./configure \
       --prefix=$out \
