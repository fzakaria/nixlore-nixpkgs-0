From: "Victor Nilsson" <victor.nilsson@etraveligroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Build library
Date: Wed, 26 Nov 2025 10:06:02 +0000
Message-ID: <465208.patch.00a6d1c99c87@nixpkgs.nixlore.dev>
In-Reply-To: <465208@nixpkgs.nixlore.dev>
References: <465208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465208/commits/00a6d1c99c87f850f0ba6ccbcd6e2db7b9bead3c
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 3f0dbb2d0f61..ad14be9b6072 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4089,6 +4089,13 @@ assertNoAdditions {
     dependencies = [
       self.nui-nvim
     ];
+    nativeBuildInputs = [ cmake ];
+    dontUseCmakeConfigure = true;
+    buildPhase = ''
+      runHook preBuild
+      make
+      runHook postBuild
+    '';
   };
 
   which-key-nvim = super.which-key-nvim.overrideAttrs {
