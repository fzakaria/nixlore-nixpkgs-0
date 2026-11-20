From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.codediff-nvim: use codediff-watcher
Date: Fri, 20 Nov 2026 09:38:11 +0000
Message-ID: <590782.patch.c49442a69e5f@nixpkgs.nixlore.dev>
In-Reply-To: <590782@nixpkgs.nixlore.dev>
References: <590782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590782/commits/c49442a69e5fa642775ca96c804ba5e2d321270a
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/codediff-nvim/default.nix    | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
index a8f34d27136d..ad80ab0b931d 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   cmake,
+  codediff-watcher,
   fetchFromGitHub,
   nix-update-script,
   vimUtils,
@@ -44,9 +45,13 @@ vimUtils.buildVimPlugin rec {
     rm -rf build
   '';
 
+  # The plugin looks for the watcher in its root before downloading it at runtime.
+  postInstall = ''
+    ln -s ${lib.getExe codediff-watcher} $out/codediff-watcher
+  ''
   # The plugin detects Nix and tries to download libgomp at runtime.
   # Symlinking it into the plugin directory fixes error message.
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     ln -s ${stdenv.cc.cc.lib}/lib/libgomp.so.1 $out/libgomp.so.1
   '';
 
