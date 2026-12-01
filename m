From: "Aveline Noir" <jm5905938@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mm-tools: fix thpmaps runtime dependencies
Date: Tue, 01 Dec 2026 09:09:58 +0000
Message-ID: <596025.patch.57942faa331a@nixpkgs.nixlore.dev>
In-Reply-To: <596025@nixpkgs.nixlore.dev>
References: <596025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596025/commits/57942faa331a8c5a170e1a36312438efa290c70b
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a Python interpreter with NumPy for thpmaps so the script can run without relying on PATH. Apply the shebang change only when the kernel source installs thpmaps.
---
 pkgs/os-specific/linux/mm-tools/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/os-specific/linux/mm-tools/default.nix b/pkgs/os-specific/linux/mm-tools/default.nix
index 5185bedf371e..c49d43610c55 100644
--- a/pkgs/os-specific/linux/mm-tools/default.nix
+++ b/pkgs/os-specific/linux/mm-tools/default.nix
@@ -1,8 +1,12 @@
 {
   stdenv,
   linux,
+  python3,
 }:
 
+let
+  thpmapsPython = python3.withPackages (ps: [ ps.numpy ]);
+in
 stdenv.mkDerivation {
   pname = "mm-tools";
   inherit (linux) version src;
@@ -11,6 +15,13 @@ stdenv.mkDerivation {
 
   preConfigure = "cd tools/mm";
 
+  postInstall = ''
+    if [ -f "$out/bin/thpmaps" ]; then
+      substituteInPlace "$out/bin/thpmaps" \
+        --replace-fail '#!/usr/bin/env python3' '#!${thpmapsPython.interpreter}'
+    fi
+  '';
+
   meta = {
     inherit (linux.meta) license platforms;
     description = "Set of virtual memory tools";
