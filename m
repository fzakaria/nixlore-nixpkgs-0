From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] macvim: resign the binary on aarch64-darwin
Date: Thu, 23 Oct 2025 09:51:28 +0000
Message-ID: <454837.patch.f7c3c92c7a4b@nixpkgs.nixlore.dev>
In-Reply-To: <454837@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837/commits/f7c3c92c7a4b2180c0a50abad7f6e0e65c79da03
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to resign the binary after running `install_name_tool` or it
will have an invalid code signature.
---
 pkgs/applications/editors/vim/macvim.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index 85aab70ef948..9b0dcb4df47c 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -14,8 +14,13 @@
   darwin,
   libiconv,
   python3,
+  rcodesign,
 }:
 
+let
+  inherit (lib) optional optionalString;
+in
+
 # Try to match MacVim's documented script interface compatibility
 let
   #perl = perl540;
@@ -49,7 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     buildSymlinks
-  ];
+  ]
+  ++ optional stdenv.isAarch64 rcodesign;
   buildInputs = [
     gettext
     ncurses
@@ -205,6 +211,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Remove manpages from tools we aren't providing
     find $out/Applications/MacVim.app/Contents/man \( -name evim.1 -or -name eview.1 \) -delete
     rm $out/Applications/MacVim.app/Contents/man/man1/mvim.1
+  ''
+  + optionalString stdenv.isAarch64 ''
+    # Resign the binary and set the linker-signed flag.
+    rcodesign sign --code-signature-flags linker-signed $exe
   '';
 
   # We rely on the user's Xcode install to build. It may be located in an arbitrary place, and
