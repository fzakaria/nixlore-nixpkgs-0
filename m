From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dejavu-fonts: enable strictDeps, enable structuredAttrs
Date: Mon, 14 Sep 2026 14:31:15 +0000
Message-ID: <563235.patch.d883b3e838aa@nixpkgs.nixlore.dev>
In-Reply-To: <563235@nixpkgs.nixlore.dev>
References: <563235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563235/commits/d883b3e838aa23f5371e128e45b39e2f6718cf27
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/dejavu-fonts/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix
index 12d35f592a18..f06b8ef86e9c 100644
--- a/pkgs/data/fonts/dejavu-fonts/default.nix
+++ b/pkgs/data/fonts/dejavu-fonts/default.nix
@@ -40,6 +40,8 @@ let
       perlPackages.FontTTF
     ];
 
+    strictDeps = true;
+
     src = fetchFromGitHub {
       owner = "dejavu-fonts";
       repo = "dejavu-fonts";
@@ -53,25 +55,37 @@ let
 
     installPhase = "install -m444 -Dt $out/share/fonts/truetype build/*.ttf";
 
+    __structuredAttrs = true;
+
     inherit meta;
   };
 
   minimal = stdenv.mkDerivation {
     pname = "dejavu-fonts-minimal";
     inherit version;
+    strictDeps = true;
+
     buildCommand = ''
       install -m444 -Dt $out/share/fonts/truetype ${full-ttf}/share/fonts/truetype/DejaVuSans.ttf
     '';
+
+    __structuredAttrs = true;
+
     inherit meta;
   };
 in
 stdenv.mkDerivation {
   pname = "dejavu-fonts";
   inherit version;
+  strictDeps = true;
+
   buildCommand = ''
     install -m444 -Dt $out/share/fonts/truetype ${full-ttf}/share/fonts/truetype/*.ttf
     ln -s --relative --force --target-directory=$out/share/fonts/truetype ${minimal}/share/fonts/truetype/DejaVuSans.ttf
   '';
+
+  __structuredAttrs = true;
+
   inherit meta;
 
   passthru = { inherit minimal full-ttf; };
