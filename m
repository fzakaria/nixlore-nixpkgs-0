From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] minimal-bootstrap.glibc: --disable-{nscd,build-nscd,profile,timezone-tools,mathvec}
Date: Wed, 06 May 2026 16:49:03 +0000
Message-ID: <517368.patch.9eb073dafa87@nixpkgs.nixlore.dev>
In-Reply-To: <517368@nixpkgs.nixlore.dev>
References: <517368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517368/commits/9eb073dafa87aa513a1ac5e353c3c9948903f072
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
index b1df854db276..f156f862ecc0 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -104,7 +104,12 @@ bash.runCommand "${pname}-${version}"
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
       --with-headers=${linux-headers}/include \
-      --disable-dependency-tracking
+      --disable-dependency-tracking \
+      --disable-nscd \
+      --disable-build-nscd \
+      --disable-profile \
+      --disable-timezone-tools \
+      --disable-mathvec
 
     # Build
     make -j $NIX_BUILD_CORES
