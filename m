From: "vinylen" <victor@viclab.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.codediff-nvim: fix missing libgomp dependency
Date: Thu, 22 Jan 2026 19:09:11 +0000
Message-ID: <482779.patch.17a3c3b3b0ac@nixpkgs.nixlore.dev>
In-Reply-To: <482779@nixpkgs.nixlore.dev>
References: <482779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482779/commits/17a3c3b3b0acc034f997d0d0d748b58af12d71dd
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/non-generated/codediff-nvim/default.nix   | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
index 12577a31a20b..556ae62513db 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
@@ -5,6 +5,8 @@
   nix-update-script,
   vimUtils,
   vimPlugins,
+  autoPatchelfHook,
+  stdenv,
 }:
 vimUtils.buildVimPlugin rec {
   pname = "codediff.nvim";
@@ -19,7 +21,8 @@ vimUtils.buildVimPlugin rec {
 
   dependencies = [ vimPlugins.nui-nvim ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
   dontUseCmakeConfigure = true;
   buildPhase = ''
     runHook preBuild
@@ -27,6 +30,12 @@ vimUtils.buildVimPlugin rec {
     runHook postBuild
   '';
 
+  # The plugin detects Nix and tries to download libgomp at runtime.
+  # Symlinking it into the plugin directory fixes error message.
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    ln -s ${stdenv.cc.cc.lib}/lib/libgomp.so.1 $out/libgomp.so.1
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
