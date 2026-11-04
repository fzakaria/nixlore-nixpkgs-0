From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macvim: enable image support
Date: Wed, 04 Nov 2026 10:43:06 +0000
Message-ID: <583138.patch.325180139c81@nixpkgs.nixlore.dev>
In-Reply-To: <583138@nixpkgs.nixlore.dev>
References: <583138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583138/commits/325180139c8184c98c4ff0f6e1515816b1cd3926
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the pixman library to enable the `+image` and `+image_popup`
features (see `:h popup-image`).
---
 pkgs/applications/editors/vim/macvim.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index ec16216f649a..8184487bc0f2 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -12,6 +12,7 @@
   perl,
   luajit,
   python3,
+  pixman,
   # Setting withXcodePath makes it use that instead of the system-default Xcode.
   # This can be set to one of the `darwin.xcode_*` packages as well.
   # If set, this should be a path to Xcode.app, e.g. `"/Applications/Xcode.app"`.
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     tcl
     perl
     python3
+    pixman
   ];
 
   patches = [
@@ -117,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-perlinterp=yes"
     "--enable-rubyinterp=yes"
     "--enable-tclinterp=yes"
+    "--enable-pixman"
     "--without-local-dir"
     "--with-luajit"
     "--with-lua-prefix=${luajit}"
