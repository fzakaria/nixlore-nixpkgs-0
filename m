From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.codediff-nvim: cleanup build files
Date: Thu, 02 Apr 2026 10:24:25 +0000
Message-ID: <505975.patch.5ce65923e922@nixpkgs.nixlore.dev>
In-Reply-To: <505975@nixpkgs.nixlore.dev>
References: <505975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505975/commits/5ce65923e922382a38e9a2228d9a1f7d30d180d9
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/codediff-nvim/default.nix      | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
index ebfc54af7e21..2612059c6382 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
@@ -30,6 +30,11 @@ vimUtils.buildVimPlugin rec {
     runHook postBuild
   '';
 
+  # Cleanup
+  preInstall = ''
+    rm -rf build
+  '';
+
   # The plugin detects Nix and tries to download libgomp at runtime.
   # Symlinking it into the plugin directory fixes error message.
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
