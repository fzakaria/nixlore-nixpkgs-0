From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins.kenjutu-nvim: fix build with system libraries
Date: Wed, 11 Nov 2026 14:08:57 +0000
Message-ID: <586736.patch.f7e7e976c1b4@nixpkgs.nixlore.dev>
In-Reply-To: <586736@nixpkgs.nixlore.dev>
References: <586736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586736/commits/f7e7e976c1b46ddfc366535c5eb499f44f817a2e
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/kenjutu-nvim/default.nix      | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix
index d352c55c7658..5b7937343e38 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix
@@ -4,6 +4,7 @@
   lib,
   makeBinaryWrapper,
   nix-update-script,
+  libgit2,
   openssl,
   pkg-config,
   rustPlatform,
@@ -38,7 +39,10 @@ let
       "kenjutu-nvim"
     ];
 
-    buildInputs = [ openssl ];
+    buildInputs = [
+      libgit2
+      openssl
+    ];
     nativeBuildInputs = [
       makeBinaryWrapper
       pkg-config
