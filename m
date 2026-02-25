From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] fixup! minimal-bootstrap.glibc: fix binutils prefix
Date: Wed, 25 Feb 2026 18:19:03 +0000
Message-ID: <494106.patch.3aa16b9cc361@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106/commits/3aa16b9cc361b5b26f5716056a7f1df32bf18bca
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
index d6f858bafe17..e8ad36f2a493 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -78,7 +78,6 @@ bash.runCommand "${pname}-${version}"
     export LDFLAGS="-L${libgcc}/lib -L${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version} -B${libgcc}/lib -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}"
     # libstdc++.so is built against musl and fails to link
     export CXX=false
-
     bash ../configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
