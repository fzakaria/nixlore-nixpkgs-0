From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmplay2: use deno as yt-dlp js-runtime
Date: Wed, 27 May 2026 09:11:02 +0000
Message-ID: <524743.patch.ec082eafd0ea@nixpkgs.nixlore.dev>
In-Reply-To: <524743@nixpkgs.nixlore.dev>
References: <524743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524743/commits/ec082eafd0ea69d40106dd6b0b77bfa95531ed87
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmplay2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 1da91154fb60..46774f4b6203 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -24,6 +24,7 @@
   vulkan-headers,
   vulkan-tools,
   rubberband,
+  deno,
   # Configurable options
   qtVersion ? "6", # Can be 5 or 6
 }:
@@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     taglib
     vulkan-headers-qmplay2
     vulkan-tools
+    deno
   ]
   ++ lib.optionals (qtVersion == "6") [
     rubberband
@@ -93,6 +95,9 @@ stdenv.mkDerivation (finalAttrs: {
   # But sometimes we come across case-insensitive filesystems...
   postInstall = ''
     [ -e $out/bin/qmplay2 ] || ln -s $out/bin/QMPlay2 $out/bin/qmplay2
+
+    wrapQtApp $out/bin/qmplay2 \
+      --prefix PATH : ${lib.makeBinPath [ deno ]}
   '';
 
   passthru = {
