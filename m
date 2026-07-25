From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helix: add system clipboard support
Date: Sat, 25 Jul 2026 09:37:48 +0000
Message-ID: <545553.patch.93b681203026@nixpkgs.nixlore.dev>
In-Reply-To: <545553@nixpkgs.nixlore.dev>
References: <545553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545553/commits/93b68120302645a44afdbc9bf2d53356762b220b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helix/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index e301693489f6..408d2ac243fe 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -6,6 +6,7 @@
   helix-unwrapped,
   removeReferencesTo,
   pkgs,
+  xsel,
   tree-sitter-grammars,
   lockedGrammars ? lib.importJSON ./grammars.json,
   grammarsOverlay ? (
@@ -103,7 +104,9 @@ symlinkJoin {
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   postBuild = ''
-    wrapProgram $out/bin/hx --set HELIX_RUNTIME "${runtimeDir}"
+    wrapProgram $out/bin/hx \
+      --prefix PATH : ${lib.makeBinPath [ xsel ]} \
+      --set HELIX_RUNTIME "${runtimeDir}"
   '';
 
   passthru = {
