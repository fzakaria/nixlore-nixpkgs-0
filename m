From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vimPlugins.distant-nvim: add distant runtime dep
Date: Sun, 20 Sep 2026 03:50:16 +0000
Message-ID: <565123.patch.868c19ba5e8e@nixpkgs.nixlore.dev>
In-Reply-To: <565123@nixpkgs.nixlore.dev>
References: <565123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565123/commits/868c19ba5e8e323e9bb5c239fd54ddbbc96dd3f3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 121108697392..506ffecf8d9a 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -21,6 +21,7 @@
   dailies,
   dasht,
   deno,
+  distant,
   direnv,
   fzf,
   fzy,
@@ -1373,6 +1374,10 @@ assertNoAdditions {
     '';
   });
 
+  distant-nvim = super.distant-nvim.overrideAttrs {
+    runtimeDeps = [ distant ];
+  };
+
   dotnet-nvim = super.dotnet-nvim.overrideAttrs {
     dependencies = with self; [
       telescope-nvim
