From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vimPlugins.codesnap-nvim: fix darwin build
Date: Sun, 23 Nov 2025 18:49:04 +0000
Message-ID: <464350.patch.6b853a18f976@nixpkgs.nixlore.dev>
In-Reply-To: <464350@nixpkgs.nixlore.dev>
References: <464350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464350/commits/6b853a18f976559d226abfe5b3ac3c0b1dbab483
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/non-generated/codesnap-nvim/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix
index cfe63d8b891c..0388ace01723 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix
@@ -29,6 +29,9 @@ let
       rustPlatform.bindgenHook
     ];
 
+    # Allow undefined symbols on Darwin - they will be provided by Neovim's LuaJIT runtime
+    env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
+
     buildInputs = [
       libuv.dev
     ];
