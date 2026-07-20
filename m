From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] minimal-bootstrap/mes: partially apply removePrefix
Date: Mon, 20 Jul 2026 14:35:26 +0000
Message-ID: <543869.patch.567847e6654b@nixpkgs.nixlore.dev>
In-Reply-To: <543869@nixpkgs.nixlore.dev>
References: <543869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543869/commits/567847e6654b198fdd790cd7a98b45f580953f36
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
index 7c3335ed1f21..3ed34e3ad2f6 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
@@ -337,6 +337,7 @@ let
   compiler =
     let
       objs = filter isString (split " " mes_SOURCES);
+      removeSrcPrefix = lib.removePrefix "src/";
     in
     kaem.runCommand "${pname}-${version}"
       {
@@ -360,7 +361,7 @@ let
             -I ${srcPrefix}/include/linux/${arch} \
             -I ${srcPost}/mes-${version}/src \
             -c \
-            -o ${lib.removePrefix "src/" obj}.o \
+            -o ${removeSrcPrefix obj}.o \
             ${srcPost}/mes-${version}/${obj}
         '') objs}
 
@@ -373,7 +374,7 @@ let
           -nostdlib \
           -o ''${out}/bin/mes \
           ${libs}/lib/${arch}-mes/crt1.o \
-          ${lib.concatMapStringsSep " " (obj: "${lib.removePrefix "src/" obj}.o") objs}
+          ${lib.concatMapStringsSep " " (obj: "${removeSrcPrefix obj}.o") objs}
       '';
 in
 {
