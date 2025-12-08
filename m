From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins.moveline-nvim: fix darwin build
Date: Mon, 08 Dec 2025 02:57:59 +0000
Message-ID: <468860.patch.f0b87009aaa0@nixpkgs.nixlore.dev>
In-Reply-To: <468860@nixpkgs.nixlore.dev>
References: <468860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468860/commits/f0b87009aaa0011beb4a49362d0aaf1bf94a8951
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/non-generated/moveline-nvim/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
index b1220a1da25b..4acd1d8d7d48 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
@@ -25,6 +25,8 @@ let
     postPatch = ''
       ln -s ${./Cargo.lock} Cargo.lock
     '';
+
+    env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
   };
 in
 vimUtils.buildVimPlugin {
