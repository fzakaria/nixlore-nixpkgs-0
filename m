From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] vimPlugins.parinfer-rust: move to non-generated
Date: Sun, 31 Aug 2025 13:36:59 +0000
Message-ID: <438906.patch.6889f7b42b0a@nixpkgs.nixlore.dev>
In-Reply-To: <438906@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906/commits/6889f7b42b0a18ef4dda6701881b2bf6969aa07b
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/parinfer-rust/default.nix        | 1 +
 pkgs/applications/editors/vim/plugins/overrides.nix            | 3 ---
 2 files changed, 1 insertion(+), 3 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/parinfer-rust/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/parinfer-rust/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/parinfer-rust/default.nix
new file mode 100644
index 000000000000..bb36ee777641
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/parinfer-rust/default.nix
@@ -0,0 +1 @@
+{ parinfer-rust }: parinfer-rust
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 582935c2d842..44fa507b39c6 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -36,7 +36,6 @@
   nodejs,
   openscad,
   openssh,
-  parinfer-rust,
   ranger,
   ripgrep,
   sqlite,
@@ -2867,8 +2866,6 @@ in
     dependencies = [ self.nui-nvim ];
   };
 
-  inherit parinfer-rust;
-
   parpar-nvim = super.parpar-nvim.overrideAttrs {
     dependencies = with self; [
       nvim-parinfer
