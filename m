From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.slang-server-nvim: add slang-server as runtime dependency
Date: Sat, 05 Sep 2026 06:49:39 +0000
Message-ID: <560128.patch.42c3f76f4069@nixpkgs.nixlore.dev>
In-Reply-To: <560128@nixpkgs.nixlore.dev>
References: <560128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560128/commits/42c3f76f40693fd90a3e8bb214386b93c603d26b
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 3e0037cad3a4..8e893e6f77f7 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -40,6 +40,7 @@
   openssl,
   ranger,
   ripgrep,
+  slang-server,
   sqlite,
   sshfs,
   stylish-haskell,
@@ -4164,6 +4165,10 @@ assertNoAdditions {
   });
 
   slang-server-nvim = super.slang-server-nvim.overrideAttrs {
+    runtimeDeps = [
+      slang-server
+    ];
+
     dependencies = [ self.nui-nvim ];
   };
 
