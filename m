From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] ngn-k: add passthru.tests
Date: Fri, 27 Nov 2026 17:33:20 +0000
Message-ID: <594272.patch.6bdc3b6bb03f@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/6bdc3b6bb03f44d0087516ae0bca37b0096f41cd
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngn-k/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index e50812579e6b..b23c59a3802f 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -4,9 +4,11 @@
   fetchFromCodeberg,
   makeWrapper,
   runtimeShell,
+  runCommand,
+  util-linux,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ngn-k";
   version = "0-unstable-2025-11-17";
 
@@ -56,6 +58,20 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests.repl = runCommand "ngn-k-repl-test" { nativeBuildInputs = [ util-linux ]; } ''
+    printf '\\a\n 2!!7!4\n' \
+      | script -qec ${lib.getExe' finalAttrs.finalPackage "k-repl"} /dev/null \
+        > "$out" 2>&1 || true
+    grep -q 'GNU AFFERO GENERAL PUBLIC LICENSE' "$out"
+    grep -q '0 1 0 1' "$out"
+  '';
+
+  passthru.tests.eval = runCommand "ngn-k-eval-test" { } ''
+    echo '2!!7!4' > prog.k
+    ${lib.getExe' finalAttrs.finalPackage "k"} prog.k > "$out"
+    [ "$(cat "$out")" = "0 1 0 1" ]
+  '';
+
   meta = {
     description = "Simple fast vector programming language";
     homepage = "https://codeberg.org/ngn/k";
@@ -63,4 +79,4 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.sternenseemann ];
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   };
-}
+})
