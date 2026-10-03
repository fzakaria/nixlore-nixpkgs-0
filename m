From: "GalaxAI" <92019780+GalaxAI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: fix node-pty C++ runtime lookup on Linux
Date: Sat, 03 Oct 2026 07:53:16 +0000
Message-ID: <569702.patch.dda9051cc8e5@nixpkgs.nixlore.dev>
In-Reply-To: <569702@nixpkgs.nixlore.dev>
References: <569702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569702/commits/dda9051cc8e52e4f71cf5252e9f0c14e96244b40
X-GitHub-Login: galaxai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the host node-pty prebuild C++ runtime search path explicitly, since the vendored tree skips ELF patching and Electron cannot otherwise load libstdc++.so.6.

Assisted-by: Codex (GPT-6-Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index bff05329d469..b75cc852fae2 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -202,6 +202,13 @@ stdenv.mkDerivation (
       done
     '';
 
+    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Electron's Node runtime does not provide libstdc++ for the bundled node-pty prebuild
+      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${stdenv.hostPlatform.node.arch}/pty.node; do
+        patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} "$module"
+      done
+    '';
+
     desktopItems = [
       (makeDesktopItem {
         name = "t3code";
