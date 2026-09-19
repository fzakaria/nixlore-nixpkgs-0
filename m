From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gel-postgresql: add perl to nativeBuildInputs
Date: Sat, 19 Sep 2026 14:28:38 +0000
Message-ID: <564944.patch.d3bcadeb5c5f@nixpkgs.nixlore.dev>
In-Reply-To: <564944@nixpkgs.nixlore.dev>
References: <564944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564944/commits/d3bcadeb5c5f4997e6bb20207fbe9154cd29729d
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream configure probes for perl unconditionally (like stock
postgresql, which carries perl in nativeBuildInputs regardless of
PL/Perl support). Fixes the worker-reported 'Perl not found'
configure error.

Assisted-by: OpenCode (Muse Spark)
---
 pkgs/by-name/ge/gel-postgresql/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/gel-postgresql/package.nix b/pkgs/by-name/ge/gel-postgresql/package.nix
index 5f2a9ced3149..354755731a9d 100644
--- a/pkgs/by-name/ge/gel-postgresql/package.nix
+++ b/pkgs/by-name/ge/gel-postgresql/package.nix
@@ -8,6 +8,7 @@
   libxml2,
   lz4,
   openssl,
+  perl,
   pkg-config,
   readline,
   stdenv,
@@ -55,6 +56,9 @@ in
     nativeBuildInputs = [
       bison
       flex
+      # Unconditional like stock postgresql: configure probes for perl
+      # regardless of PL/Perl support.
+      perl
       pkg-config
     ];
 
@@ -83,12 +87,12 @@ in
       "--with-zstd"
     ];
 
-  env.NIX_CFLAGS_COMPILE = "-UUSE_PRIVATE_ENCODING_FUNCS";
+    env.NIX_CFLAGS_COMPILE = "-UUSE_PRIVATE_ENCODING_FUNCS";
 
-  strictDeps = true;
-  __structuredAttrs = true;
+    strictDeps = true;
+    __structuredAttrs = true;
 
-  enableParallelBuilding = true;
+    enableParallelBuilding = true;
 
     postInstall = ''
       # Gel-coupled extensions, built exactly like upstream's in-tree build
