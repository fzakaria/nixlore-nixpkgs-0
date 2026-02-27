From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] opn2bankeditor: modernize derivation
Date: Fri, 27 Feb 2026 16:52:51 +0000
Message-ID: <494872.patch.3b1d00b3fe76@nixpkgs.nixlore.dev>
In-Reply-To: <494872@nixpkgs.nixlore.dev>
References: <494872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494872/commits/3b1d00b3fe769a9ba2f772c454a824c7fbfcc6c4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opn2bankeditor/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opn2bankeditor/package.nix b/pkgs/by-name/op/opn2bankeditor/package.nix
index 8793b569a0b2..7b2e6e84e82b 100644
--- a/pkgs/by-name/op/opn2bankeditor/package.nix
+++ b/pkgs/by-name/op/opn2bankeditor/package.nix
@@ -10,15 +10,15 @@
   rtmidi,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opn2bankeditor";
   version = "1.3";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opn2bankeditor";
-    rev = "v${version}";
-    sha256 = "0niam6a6y57msbl0xj23g6l7gisv4a670q0k1zqfm34804532a32";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YigxCgGIjOrwDxNgcIwiW8d3qHlDyA7o0vUUb5SpKlo=";
   };
 
   prePatch = ''
@@ -61,9 +61,9 @@ stdenv.mkDerivation rec {
   meta = {
     mainProgram = "opn2_bank_editor";
     description = "Small cross-platform editor of the OPN2 FM banks of different formats";
-    homepage = src.meta.homepage;
+    homepage = "https://github.com/Wohlstand/opn2bankeditor";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ OPNA2608 ];
   };
-}
+})
