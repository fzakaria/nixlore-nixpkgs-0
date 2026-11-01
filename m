From: "Olando" <155000933+kywby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anydesk: split patchelf invocation for non-PIE binary
Date: Sun, 01 Nov 2026 09:04:01 +0000
Message-ID: <581673.patch.b66b7a99e165@nixpkgs.nixlore.dev>
In-Reply-To: <581673@nixpkgs.nixlore.dev>
References: <581673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581673/commits/b66b7a99e16599c490b68dd6333176b8197520a0
X-GitHub-Login: kywby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anydesk/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index c48197b88452..eab56419207a 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -142,10 +142,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}" \
-      $out/bin/anydesk
+    # AnyDesk ships a non-PIE (ET_EXEC) binary. Passing both --set-interpreter
+    # and --set-rpath in a single patchelf invocation corrupts its program
+    # headers, so the result crashes with SIGSEGV in the dynamic loader.
+    # Patch the RPATH and the interpreter in two separate passes instead.
+    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}" $out/bin/anydesk
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/anydesk
 
     wrapProgram $out/bin/anydesk \
       --prefix PATH : ${
