From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-maker: fix patchelf order to prevent startup crash
Date: Mon, 26 Oct 2026 23:42:23 +0000
Message-ID: <579438.patch.6dff80a84b5a@nixpkgs.nixlore.dev>
In-Reply-To: <579438@nixpkgs.nixlore.dev>
References: <579438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579438/commits/6dff80a84b5af6d7031426449a8e2ccf644daf7c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Material Maker 1.7 segfaults in the dynamic loader on NixOS after
the interpreter and RPATH are patched in the current order.

Reproduced with patchelf 0.19.2: setting the interpreter before the
RPATH causes the loader to segfault, while setting the RPATH first
and the interpreter afterward allows the executable to run.

Apply the RPATH update first to avoid the crash.
---
 pkgs/by-name/ma/material-maker/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 557f54970743..8a8084196f84 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -90,11 +90,16 @@ stdenv.mkDerivation (finalAttrs: {
   fixupPhase = ''
     runHook preFixup
 
+    # Keep the RPATH update before the interpreter update. Reversing this
+    # order causes the dynamic loader to segfault on the resulting binary.
     patchelf \
-      --set-interpreter '${stdenv.cc.bintools.dynamicLinker}' \
       --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} \
       $out/share/material-maker/material-maker
 
+    patchelf \
+      --set-interpreter '${stdenv.cc.bintools.dynamicLinker}' \
+      $out/share/material-maker/material-maker
+
     runHook postFixup
   '';
 
