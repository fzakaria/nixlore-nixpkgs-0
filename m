From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chatgpt: trim libraries from primary runtime
Date: Sat, 31 Oct 2026 08:20:42 +0000
Message-ID: <581299.patch.f848a88ae3cd@nixpkgs.nixlore.dev>
In-Reply-To: <581299@nixpkgs.nixlore.dev>
References: <581299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581299/commits/f848a88ae3cd305f731b6089be6b97d8cf85218d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/ch/chatgpt/primary-runtime.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/ch/chatgpt/primary-runtime.nix b/pkgs/by-name/ch/chatgpt/primary-runtime.nix
index 11ac3c09e75c..6803562d32ba 100644
--- a/pkgs/by-name/ch/chatgpt/primary-runtime.nix
+++ b/pkgs/by-name/ch/chatgpt/primary-runtime.nix
@@ -80,6 +80,22 @@ stdenv.mkDerivation (finalAttrs: {
     find "$root" \
       \( -name 'libstdc++.so*' -o -name 'libgcc_s.so*' \) -delete
 
+    # Share ABI-compatible libraries with Nixpkgs; retain LibreOffice's patched libraries.
+    # Keep libjpeg.so.8 because Nixpkgs provides libjpeg.so.62.
+    find "$root/dependencies/native" \
+      \( -name 'libexpat.so*' \
+      -o -name 'libfontconfig.so*' \
+      -o -name 'libfreetype.so*' \
+      -o -name 'libicudata.so*' \
+      -o -name 'libicui18n.so*' \
+      -o -name 'libicuuc.so*' \
+      -o -name 'liblcms2.so*' \
+      -o -name 'libopenjp2.so*' \
+      -o -name 'libpixman-1.so*' \
+      -o -name 'libpng16.so*' \
+      -o -name 'libxml2.so*' \
+      -o -name 'libz.so*' \) -delete
+
     HOST_PATH="$root/dependencies/python/bin:$root/dependencies/node/bin:${lib.makeBinPath [ bash ]}" \
       patchShebangs --host "$root"
     runHook postInstall
