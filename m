From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] movim: use makeBinaryWrapper for binary
Date: Fri, 23 Oct 2026 16:21:28 +0000
Message-ID: <577935.patch.b4a5d199cfad@nixpkgs.nixlore.dev>
In-Reply-To: <577935@nixpkgs.nixlore.dev>
References: <577935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577935/commits/b4a5d199cfad6400998aee1894a2cb10810e7ab3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/movim/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
index 5952193c5c0f..782f94a926d0 100644
--- a/pkgs/by-name/mo/movim/package.nix
+++ b/pkgs/by-name/mo/movim/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   writeShellScript,
-  dash,
+  makeBinaryWrapper,
   gitMinimal,
   php,
   phpCfg ? null,
@@ -84,10 +84,12 @@ php.buildComposerProject2 (finalAttrs: {
     }
   );
 
-  nativeBuildInputs =
-    lib.optional minify.script.enable esbuild
-    ++ lib.optional minify.style.enable lightningcss
-    ++ lib.optional minify.svg.enable scour;
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ]
+  ++ lib.optional minify.script.enable esbuild
+  ++ lib.optional minify.style.enable lightningcss
+  ++ lib.optional minify.svg.enable scour;
 
   # Composer ≥2.8 defaults preferred-install to
   # dist only (not auto), which prevents fallback
@@ -172,11 +174,8 @@ php.buildComposerProject2 (finalAttrs: {
 
   postInstall = ''
     mkdir -p $out/bin
-    cat << EOF > $out/bin/movim
-    #!${lib.getExe dash}
-    ${lib.getExe finalAttrs.php} $out/share/php/movim/daemon.php "\$@"
-    EOF
-    chmod +x $out/bin/movim
+    makeBinaryWrapper "${lib.getExe finalAttrs.php}" "$out/bin/movim" \
+      --add-flag "$out/share/php/movim/daemon.php"
 
     mkdir -p \
       $out/share/bash-completion/completion \
