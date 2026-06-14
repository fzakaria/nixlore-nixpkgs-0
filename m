From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] backintime-common: split `doc` & `man` outputs
Date: Sun, 14 Jun 2026 16:49:31 +0000
Message-ID: <531716.patch.f236e94578fe@nixpkgs.nixlore.dev>
In-Reply-To: <531716@nixpkgs.nixlore.dev>
References: <531716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531716/commits/f236e94578fe2b0367afa54cd569b89f1268a410
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output size changes:
out: 3152K -> 2864K
doc: 0 -> 272K
man: 0 -> 16K
---
 pkgs/by-name/ba/backintime-common/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backintime-common/package.nix b/pkgs/by-name/ba/backintime-common/package.nix
index e9fb6e0d9025..61cb8657d877 100644
--- a/pkgs/by-name/ba/backintime-common/package.nix
+++ b/pkgs/by-name/ba/backintime-common/package.nix
@@ -46,6 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/33Lx62S/9RcqrfJumE6/o3KnAObBa3DcmuGkcOXIQE=";
   };
 
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
   nativeBuildInputs = [
     makeWrapper
     gettext
@@ -79,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "'grep'" "'${lib.getExe gnugrep}'" \
 
     substituteInPlace "bitlicense.py" \
-      --replace-fail "/usr/share/doc" "$out/share/doc" \
+      --replace-fail "/usr/share/doc" "$doc/share/doc" \
   '';
 
   dontAddPrefix = true;
