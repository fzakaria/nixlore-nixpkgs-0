From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] opl3bankeditor: modernize derivation, switch to finalAttrs
Date: Fri, 27 Feb 2026 16:52:49 +0000
Message-ID: <494872.patch.d97f4dd2abe5@nixpkgs.nixlore.dev>
In-Reply-To: <494872@nixpkgs.nixlore.dev>
References: <494872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494872/commits/d97f4dd2abe5ac658c820a8f154756ebe12d0bfd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opl3bankeditor/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opl3bankeditor/package.nix b/pkgs/by-name/op/opl3bankeditor/package.nix
index 11d4b7005ee8..52f3f6372e9d 100644
--- a/pkgs/by-name/op/opl3bankeditor/package.nix
+++ b/pkgs/by-name/op/opl3bankeditor/package.nix
@@ -10,15 +10,15 @@
   rtmidi,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opl3bankeditor";
   version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opl3bankeditor";
-    rev = "v${version}";
-    sha256 = "08krbxlxgmc7i2r2k6d6wgi0m6k8hh3j60xf21kz4kp023w613sa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-So9g+BDgTvJnEK4DIweEaJoK4uOmmSmyiIfV12lfeSI=";
   };
 
   prePatch = ''
@@ -61,9 +61,9 @@ stdenv.mkDerivation rec {
   meta = {
     mainProgram = "opl3_bank_editor";
     description = "Small cross-platform editor of the OPL3 FM banks of different formats";
-    homepage = src.meta.homepage;
+    homepage = "https://github.com/Wohlstand/opl3bankeditor";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ OPNA2608 ];
   };
-}
+})
