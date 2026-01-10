From: "arne" <noreply@null.arnes.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-chickadee: ensure `chickadee` binary can resolve dynamic libaries via `LD_LIBARY_PATH`
Date: Sat, 10 Jan 2026 10:52:44 +0000
Message-ID: <478696.patch.4e981782ed4e@nixpkgs.nixlore.dev>
In-Reply-To: <478696@nixpkgs.nixlore.dev>
References: <478696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478696/commits/4e981782ed4eb3adc047351a16821059154b50a1
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-chickadee/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guile-chickadee/package.nix b/pkgs/by-name/gu/guile-chickadee/package.nix
index f7a59f14b798..a6f0117fa8e5 100644
--- a/pkgs/by-name/gu/guile-chickadee/package.nix
+++ b/pkgs/by-name/gu/guile-chickadee/package.nix
@@ -59,7 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/chickadee \
       --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}:$GUILE_LOAD_PATH" \
-      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH"
+      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH" \
+      --prefix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath finalAttrs.buildInputs}"
   '';
 
   passthru.tests.version = testers.testVersion {
