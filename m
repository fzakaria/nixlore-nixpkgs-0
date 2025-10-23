From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] macvim: delete incorrect manpages
Date: Thu, 23 Oct 2025 09:51:26 +0000
Message-ID: <454837.patch.427a98e1292d@nixpkgs.nixlore.dev>
In-Reply-To: <454837@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837/commits/427a98e1292d7cb6a1693af54b8176fb184e6cc6
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't provide `eview` so we need to get rid of that manpage, and
there's also a bad `man/man1/mvim.1` symlink that goes nowhere.
---
 pkgs/applications/editors/vim/macvim.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index a4c87e2283bd..cb6c36d51451 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -203,7 +203,8 @@ stdenv.mkDerivation (finalAttrs: {
     install_name_tool -add_rpath ${ruby}/lib $exe
 
     # Remove manpages from tools we aren't providing
-    find $out/Applications/MacVim.app/Contents/man -name evim.1 -delete
+    find $out/Applications/MacVim.app/Contents/man \( -name evim.1 -or -name eview.1 \) -delete
+    rm $out/Applications/MacVim.app/Contents/man/man1/mvim.1
   '';
 
   # We rely on the user's Xcode install to build. It may be located in an arbitrary place, and
