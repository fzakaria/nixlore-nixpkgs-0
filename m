From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] speech-tools: add dev output with config and base_class
Date: Sat, 27 Jun 2026 18:35:55 +0000
Message-ID: <536089.patch.b4c4b648b861@nixpkgs.nixlore.dev>
In-Reply-To: <536089@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089/commits/b4c4b648b861ef9c50f0d76dd1722853333c1abd
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

festival needs config and base_class from speech-tools at build time.

Assisted-by: Claude Sonnet 4.6 Low
---
 pkgs/by-name/sp/speech-tools/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/sp/speech-tools/package.nix b/pkgs/by-name/sp/speech-tools/package.nix
index c11751b7b5f2..b3430700a5f9 100644
--- a/pkgs/by-name/sp/speech-tools/package.nix
+++ b/pkgs/by-name/sp/speech-tools/package.nix
@@ -63,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "est" "\"$out\""
   '';
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   installPhase = ''
     mkdir -p "$out"/{bin,include,lib}
     for d in bin include lib; do
@@ -71,6 +76,14 @@ stdenv.mkDerivation (finalAttrs: {
           cp -r "$(readlink -f $i)" "$out/$d"
       done
     done
+
+    mkdir -p "$dev"/{config,base_class}
+    for d in config base_class; do
+      for i in ./$d/*; do
+        test "$(basename "$i")" = "Makefile" ||
+          cp -r "$(readlink -f $i)" "$dev/$d"
+      done
+    done
   '';
 
   doCheck = true;
